import 'package:flutter/material.dart';
import 'package:grouped_list/grouped_list.dart';
import 'package:intl/intl.dart';
import 'chat_service.dart';
import 'message.dart';

class Chat extends StatefulWidget {
  const Chat({super.key});

  @override
  State<Chat> createState() => _ChatState();
}

class _ChatState extends State<Chat> {

  List<Message> messages = [];
  bool _isLoading = false;
  bool _isLoadingHistory = true;
  final TextEditingController _controller = TextEditingController();
  final ChatService _chatService = ChatService();
  // for the text coming from the Text field in Home on submit
  String? initialText;


  @override
  void initState() {
    super.initState();
    // When the screen loads, load the saved chat history
    _loadChatHistory();
  }


  // Load saved messages from device storage
  // This runs once when the screen opens
  Future<void> _loadChatHistory() async {
    try {
      final loadedMessages = await _chatService.loadChatHistory();
      setState(() {
        messages = loadedMessages.isNotEmpty
            ? loadedMessages
            : [ChatService.getWelcomeMessage()];
        _isLoadingHistory = false;
      });
      await _chatService.saveChatHistory(messages);
    } catch (e) {
      print("Error loading chat history: $e");
      setState(() {
        messages = [ChatService.getWelcomeMessage()];
        _isLoadingHistory = false;
      });
    }
  }


  // Called when user taps send button or presses enter
  // This handles the whole flow: add user message, call API, add bot response
  Future<void> _sendMessage() async {
    // Get the text from input field and remove whitespace
    final text = _controller.text.trim();

    // Don't send empty messages
    if (text.isEmpty) return;

    // Create a Message object for the user's message
    // isSentByMe = true because user sent it
    final userMessage = Message(
      text: text,
      date: DateTime.now(),
      isSentByMe: true,
    );

    // Add the user's message to the list immediately
    // This gives instant feedback - user sees their message right away
    // Insert at index 0 so newest messages are first
    setState(() {
      messages.insert(0, userMessage);
      _isLoading = true;  // Show loading spinner while waiting for bot
    });

    // Clear the input field so user can type next message
    _controller.clear();

    // Save the updated message list (with user's message)
    await _chatService.saveChatHistory(messages);

    // Send the message to the backend and get bot's response
    // Pass the current messages list for context (bot needs to know conversation history)
    final botResponseText = await _chatService.sendMessage(text, messages);

    // Create a Message object for the bot's response
    // isSentByMe = false because bot sent it
    final botMessage = Message(
      text: botResponseText,
      date: DateTime.now(),
      isSentByMe: false,
    );

    // Add bot's response to the list
    setState(() {
      messages.insert(0, botMessage);  // Insert at 0 to keep newest first
      _isLoading = false;  // Hide loading spinner
    });

    // Save the updated message list (now includes bot's response)
    await _chatService.saveChatHistory(messages);
  }


  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Only set initialText once
    if (initialText == null) {
      final args = ModalRoute
          .of(context)
          ?.settings
          .arguments;
      if (args != null && args is String) {
        initialText = args;
        // Optionally, add it to the chat immediately
        _controller.text = initialText!;
        _sendMessage(); // send it automatically
      }
    }
  }

  @override
  void dispose() {
    // Clean up the text controller when screen is closed
    // Important to prevent memory leaks
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
      return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: Colors.black,  // Make back arrow black so it's visible
        ),
        title: const Text('Chat'),
        centerTitle: true,
      ),
      body: _isLoadingHistory
      // Show loading spinner while loading chat history
          ? Center(child: CircularProgressIndicator())
      // Once loaded, show the chat UI
          : Column(
        children: [
          // The scrollable list of messages
          Expanded(
            child: GroupedListView<Message, DateTime>(
              padding: const EdgeInsets.all(8.0),
              reverse: false,  // Show newest at bottom (like normal chat apps)
              order: GroupedListOrder.DESC,  // Newest groups first
              elements: messages,

              // Group messages by date (year, month, day)
              // This creates date headers like "Nov 25, 2024"
              groupBy: (message) => DateTime(
                message.date.year,
                message.date.month,
                message.date.day,
              ),

              // Build the date header that appears above each day's messages
              groupHeaderBuilder: (Message message) => SizedBox(
                height: 40.0,
                child: Align(
                  alignment: Alignment.center,
                  child: Card(
                    color: Colors.indigo,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(8.0, 4.0, 8.0, 4.0),
                      child: Text(
                        DateFormat.yMMMd().format(message.date),
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ),

              // Build each individual message bubble
              itemBuilder: (context, Message message) => Align(
                // Align user messages to right, bot messages to left
                alignment: message.isSentByMe
                    ? Alignment.centerRight
                    : Alignment.centerLeft,
                child: Card(
                  // Different colors for user vs bot messages
                  color: message.isSentByMe
                      ? Colors.blue[300]  // User messages = blue
                      : Colors.white,     // Bot messages = white
                  child: Padding(
                    padding: EdgeInsets.all(12),
                    child: Text(message.text),
                  ),
                ),
              ),
            ),
          ),

          // The input field at the bottom
          Container(
            padding: EdgeInsets.all(8.0),
            color: Colors.grey[300],
            child: TextField(
              controller: _controller,
              enabled: !_isLoading,  // Disable input while waiting for bot response
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24.0),
                  borderSide: BorderSide.none,  // No border by default
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24.0),
                  borderSide: BorderSide(color: Colors.grey[300]!, width: 1.0),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24.0),
                  borderSide: BorderSide(color: Colors.blue, width: 2.0),  // Blue border when focused
                ),
                // Show loading spinner or send button in the suffix
                suffixIcon: _isLoading
                    ? Padding(
                  padding: EdgeInsets.all(12.0),
                  child: CircularProgressIndicator(strokeWidth: 2.0),
                )
                    : IconButton(
                  onPressed: _isLoading ? null : _sendMessage,
                  icon: Icon(Icons.send),
                ),
                contentPadding: const EdgeInsets.all(12.0),
                hintText: 'Your message here...',
              ),
              // Send message when user presses enter
              onSubmitted: (_) => _isLoading ? null : _sendMessage(),
            ),
          ),
        ],
      ),
    );
  }

}
