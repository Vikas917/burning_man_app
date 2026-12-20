import 'package:burning_man_app/features/chat/presentation/chat_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:provider/provider.dart';

class ChatBotPage extends StatefulWidget {
  const ChatBotPage({super.key});

  @override
  State<ChatBotPage> createState() => _ChatBotPageState();
}

class _ChatBotPageState extends State<ChatBotPage> {
  final TextEditingController _controller = TextEditingController();

  Future<void> sendMessage(String message) async {
    await context.read<ChatViewModel>().sendMessage(message);
  }

  @override
  Widget build(BuildContext context) {
    final chatViewModel = context.watch<ChatViewModel>();

    return Scaffold(
      appBar: AppBar(
          centerTitle: true,
          backgroundColor: Colors.deepOrangeAccent,
          title: const Text('AI ChatBot')
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: chatViewModel.messages.length + (chatViewModel.isTyping ? 1 : 0), // Show "typing" message
              itemBuilder: (context, index) {
                if (chatViewModel.isTyping && index == chatViewModel.messages.length) {
                  return Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text("Bot is typing...", style: TextStyle(color: Colors.grey)),
                    ),
                  );
                }

                final message = chatViewModel.messages[index];
                bool isUser = message['type'] == 'user';

                return Align(
                  alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                    decoration: BoxDecoration(
                      color: isUser ? Colors.deepOrangeAccent[200] : Colors.grey[300],
                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(16),
                        topRight: const Radius.circular(16),
                        bottomLeft: isUser ? const Radius.circular(16) : Radius.zero,
                        bottomRight: isUser ? Radius.zero : const Radius.circular(16),
                      ),
                    ),
                    child: MarkdownBody(
                      data: message['text'] ?? '',
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Ask something...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(12)),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.send, color: Colors.deepOrangeAccent),
                  onPressed: () {
                    String message = _controller.text.trim();
                    if (message.isNotEmpty) {
                      _controller.clear();
                      sendMessage(message);
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),

    );
  }
}







/*
import 'dart:io';
import 'dart:typed_data' as typed_data; // Add a prefix here
import 'package:dash_chat_2/dash_chat_2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gemini/flutter_gemini.dart';
import 'package:image_picker/image_picker.dart';
//import 'package:dash_chat/dash_chat.dart';

class ChatBotPage extends StatefulWidget {
  const ChatBotPage({super.key});

  @override
  State<ChatBotPage> createState() => _ChatBotPageState();
}

class _ChatBotPageState extends State<ChatBotPage> {
  final Gemini gemini = Gemini.instance;

  List<ChatMessage> messages = [];

  ChatUser currentUser = ChatUser(id: "0", firstName: "User");
  ChatUser geminiUser = ChatUser(
    id: "1",
    firstName: "Gemini",
    profileImage:
    "https://pc-tablet.com/wp-content/uploads/2023/12/gemini-logo.webp",
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("AI Chat Bot"),
      ),
      body: _buildUI(),
    );
  }

  Widget _buildUI() {
    return DashChat(
      inputOptions: InputOptions(
        trailing: [
          IconButton(
            onPressed: _sendMediaMessage,
            icon: const Icon(Icons.image),
          ),
        ],
      ),
      currentUser: currentUser,
      onSend: _sendMessage,
      messages: messages,
    );
  }

  void _sendMessage(ChatMessage chatMessage) {
    setState(() {
      messages = [chatMessage, ...messages];
    });

    try {
      String question = chatMessage.text;
      List<typed_data.Uint8List>? images;
      if (chatMessage.medias?.isNotEmpty ?? false) {
        images = [
          File(chatMessage.medias!.first.url).readAsBytesSync()
        ];
      }
      gemini.streamGenerateContent(question).listen((event) {
        ChatMessage? lastMessage = messages.isNotEmpty ? messages.first : null;
        if (lastMessage != null && lastMessage.user == geminiUser) {
          lastMessage = messages.removeAt(0);
          String response = event.content?.parts
              ?.fold("", (previous, current) => "$previous ${current.text}") ??
              "";
          lastMessage.text += response;
          setState(() {
            messages = [lastMessage!, ...messages];
          });
        } else {
          String response = event.content?.parts
              ?.fold("", (previous, current) => "$previous$current") ??
              "";
          ChatMessage message = ChatMessage(
            user: geminiUser,
            createdAt: DateTime.now(),
            text: response,
          );
          setState(() {
            messages = [message, ...messages];
          });
        }
      });
    } catch (e) {
      print(e);
    }
  }

  void _sendMediaMessage() async {
    ImagePicker picker = ImagePicker();
    XFile? file = await picker.pickImage(source: ImageSource.gallery);
    if (file != null) {
      ChatMessage chatMessage = ChatMessage(
        user: currentUser,
        createdAt: DateTime.now(),
        text: "Describe this picture?",
        medias: [
          ChatMedia(url: file.path, fileName: file.name, type: MediaType.image)
        ],
      );
      _sendMessage(chatMessage);
    }
  }
}

extension on Part {
  get text => null;
}
*/



/*
import 'package:chat_gpt_sdk/chat_gpt_sdk.dart';
import 'package:dash_chat_2/dash_chat_2.dart';
import 'package:flutter/material.dart';

import 'constants.dart';

  class ChatBotPage extends StatefulWidget {
    const ChatBotPage({super.key});

    @override
    State<ChatBotPage> createState() => _ChatBotPageState();
  }

class _ChatBotPageState extends State<ChatBotPage> {

  final _openAI = OpenAI.instance.build(
      token: OPENAI_API_KEY,
    baseOption: HttpSetup(
      receiveTimeout: const Duration(
        seconds: 5,
      ),
    ),
      enableLog: true,
  );

  final ChatUser _currentUser = ChatUser(id: '1',firstName: 'Vikas',lastName: 'Jangid');
  final ChatUser _gptChatUser = ChatUser(id: '2',firstName: 'Chat',lastName: 'GPT');

  List<ChatMessage> _messages = <ChatMessage>[];
  List<ChatUser> _typingUsers = <ChatUser>[];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrangeAccent,
          title: Text(
            'AI Assistant Chat Bot',
            style: TextStyle(
              color: Colors.white,
            ),
          ),
      ),
      body: DashChat(
          currentUser: _currentUser,
          typingUsers: _typingUsers,
          messageOptions: const MessageOptions(
            currentUserContainerColor: Colors.black,
            containerColor: Colors.deepOrangeAccent,
            textColor: Colors.white,
          ),
          onSend: (ChatMessage m) {
        getChatResponse(m);
      },
          messages: _messages),
    );
  }
  Future<void> getChatResponse(ChatMessage m) async {
    setState(() {
      _messages.insert(0, m);  // Insert the new message
      _typingUsers.add(_gptChatUser);  // Add GPT user to typing list
    });

    List<Messages> _messagesHistory = _messages.map((m) {
      if (m.user == _currentUser) {
        return Messages(role: Role.user, content: m.text);
      } else {
        return Messages(role: Role.assistant, content: m.text);
      }
    }).toList();  // Mapping to create the message history

    // Convert the List<Messages> to List<Map<String, dynamic>>
    List<Map<String, dynamic>> messagesMap = _messagesHistory.map((message) {
      return {
        'role': message.role.toString().split('.').last,  // Assuming role is an enum
        'content': message.content,
      };
    }).toList();

    // Create the request object
    final request = ChatCompleteText(
      model: Gpt4ChatModel(),
      messages: messagesMap,  // Pass the converted list of maps
      maxToken: 200,
    );

    // Get the response from the API
    final response = await _openAI.onChatCompletion(request: request);

    for (var element in response!.choices) {
      if (element.message != null) {
        setState(() {
          _messages.insert(0, ChatMessage(
            user: _gptChatUser,
            createdAt: DateTime.now(),
            text: element.message!.content,
          ));
        });
      }
    }

    // Remove GPT user from typing list after response is received
    setState(() {
      _typingUsers.remove(_gptChatUser);
    });
  }
}
*/
