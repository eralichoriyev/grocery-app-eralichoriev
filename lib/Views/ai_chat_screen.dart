import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_ai/firebase_ai.dart';
import 'package:grocery_app/Utils/contants.dart'; // ✅ use the correct import

class AIChatScreen extends StatefulWidget {
  const AIChatScreen({super.key});

  @override
  State<AIChatScreen> createState() => _AIChatScreenState();
}

class _AIChatScreenState extends State<AIChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final CollectionReference messages = FirebaseFirestore.instance.collection(
    'chats/default/messages',
  );
  final CollectionReference products = FirebaseFirestore.instance.collection(
    'myAppCpollection',
  );

  Future<void> _sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    await messages.add({
      'sender': 'user',
      'text': text,
      'timestamp': FieldValue.serverTimestamp(),
    });
    _controller.clear();

    final model = FirebaseAI.googleAI().generativeModel(
      model: "gemini-2.0-flash",
    );

    // Step 1: Extract product keywords
    final keywordResponse = await model.generateContent([
      Content.multi([
        TextPart("""
Extract the main grocery product(s) mentioned in the customer request below.
Return only a comma-separated list of product names in singular form.

Customer request: "$text"
"""),
      ]),
    ]);

    String singularize(String word) {
      word = word.toLowerCase().trim();
      if (word.endsWith('ies')) return word.substring(0, word.length - 3) + 'y';
      if (word.endsWith('es')) return word.substring(0, word.length - 2);
      if (word.endsWith('s') && word.length > 1)
        return word.substring(0, word.length - 1);
      return word;
    }

    final extractedKeywords = keywordResponse.text ?? "";
    final keywords = extractedKeywords
        .split(',')
        .map((kw) => singularize(kw))
        .toList();

    // Step 2: Query Firestore
    final query = await products.orderBy(FieldPath.documentId).limit(100).get();
    final matchingProducts = query.docs.where((doc) {
      final data = doc.data() as Map<String, dynamic>;
      final name = (data['name'] ?? '').toString().toLowerCase();
      return keywords.any((kw) => name.contains(kw));
    }).toList();

    String productList;
    if (matchingProducts.isEmpty) {
      productList = "No matching products were found in stock.";
    } else {
      productList = matchingProducts
          .map((doc) {
            final data = doc.data() as Map<String, dynamic>;
            return "${data['name']} - \$${data['price']} (${data['stock']} available)";
          })
          .join("\n");
    }

    // Step 3: Generate final AI response
    final response = await model.generateContent([
      Content.multi([
        TextPart("""
You are a friendly grocery store assistant.
The customer asked: "$text".

Here are the matched products from our database:
$productList

Please answer naturally and clearly using only this data.
If the item is not in the list, politely explain it’s not in stock.
"""),
      ]),
    ]);

    final aiReply = response.text ?? "Sorry, I couldn’t find an answer.";

    await messages.add({
      'sender': 'ai',
      'text': aiReply,
      'timestamp': FieldValue.serverTimestamp(),
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: secondaryColor,
        title: const Text(
          "Grocery Assistant",
          style: TextStyle(
            color: primaryColor,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: messages.orderBy('timestamp').snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final docs = snapshot.data!.docs;
                return ListView.builder(
                  itemCount: docs.length,
                  itemBuilder: (context, i) {
                    final msg = docs[i].data() as Map<String, dynamic>;
                    return Align(
                      alignment: msg['sender'] == 'user'
                          ? Alignment.centerRight
                          : Alignment.centerLeft,
                      child: Container(
                        margin: const EdgeInsets.symmetric(
                          vertical: 4,
                          horizontal: 8,
                        ),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: msg['sender'] == 'user'
                              ? Colors.green[200]
                              : Colors.grey[300],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(msg['text'] ?? ''),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          Container(
            padding: EdgeInsets.only(left: 16, bottom: 32, right: 16, top: 12),
            decoration: BoxDecoration(
              color: secondaryColor,
              boxShadow: [
                BoxShadow(
                  offset: Offset(0, 25),
                  spreadRadius: 20,
                  blurRadius: 5,
                  color: Colors.black.withOpacity(0.45),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      hintText: "Ask about groceries...",
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send, size: 36),
                  onPressed: () => _sendMessage(_controller.text),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
