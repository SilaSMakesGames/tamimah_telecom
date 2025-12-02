import 'dart:convert';
import 'message.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;



class ChatService {

  static const String _apiUrl = 'https://flutter-backend-demo.vercel.app/api/chat';
  static const String _chatHistoryKey = 'chat_history';

  static Message getWelcomeMessage() {
    return Message(
      text: 'Hello! 👋 I\'m Tamimah Telecom Support. How can I help you today?',
      date: DateTime.now(),
      isSentByMe: false,
    );
  }

  // Load all saved messages from device storage
  // This runs when the chat screen opens
  // Returns empty list if nothing is saved (first time user)
  Future<List<Message>> loadChatHistory() async {
    try {
      // Get the SharedPreferences instance
      // This is like accessing a key-value store on the device
      final prefs = await SharedPreferences.getInstance();

      // Try to get the saved chat history as a JSON string
      final historyJson = prefs.getString(_chatHistoryKey);

      // If we have saved data, parse it and return the messages
      if (historyJson != null && historyJson.isNotEmpty) {
        // Decode the JSON string into a list of dynamic objects
        final List<dynamic> historyList = jsonDecode(historyJson);

        if (historyList.isNotEmpty) {
          // Convert each JSON object into a Message object
          // Using map() to transform the list, then toList() to get a List<Message>
          final loadedMessages = historyList
              .map((json) => Message.fromJson(json as Map<String, dynamic>))
              .toList();

          print('Loaded ${loadedMessages.length} messages from history');
          return loadedMessages;
        }
      }
      // If historyList is empty :
      // No saved history - return empty list
      // The UI will show welcome message instead
      return [];
    } catch (e) {
      // If something goes wrong (corrupted data, etc), just return empty list
      // Better to show welcome message than crash the app
      print('Error loading chat history: $e');
      return [];
    }
  }

  // Save all messages to device storage
  // I call this after every message (user or bot) so history is always up to date
  // Using async because SharedPreferences operations are async
  Future<void> saveChatHistory(List<Message> messages) async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // Convert all messages to JSON format
      // First map each message to its JSON representation, then encode the whole list
      final historyJson = jsonEncode(
        messages.map((msg) => msg.toJson()).toList(),
      );

      // Save the JSON string to SharedPreferences
      // This persists even after app closes
      await prefs.setString(_chatHistoryKey, historyJson);
      print('Saved ${messages.length} messages to history');
    } catch (e) {
      // If save fails, just log it - don't crash the app
      // Chat will still work, just won't save history
      print('Error saving chat history: $e');
    }
  }

  // Send a message to the backend API and get bot response
  // This is the main function that talks to the server
  // Takes the user's message and conversation history for context
  Future<String> sendMessage(String userMessage, List<Message> conversationHistory) async {
    try {
      // Prepare the conversation history for the API
      // The API expects a list of {role: 'user'/'assistant', content: 'text'}
      // I take the last 10 messages for context (so the bot remembers recent conversation)
      // Exclude the current user message since we're sending it separately
      final historyForApi = conversationHistory
          .take(10)  // Only last 10 messages to keep request size reasonable
          .map((m) => <String, String>{
        'role': m.isSentByMe ? 'user' : 'assistant',  // Convert isSentByMe to role
        'content': m.text,
      })
          .toList()
          .reversed  // Reverse so oldest is first (API might expect chronological order)
          .toList();

      // Make the HTTP POST request to the backend
      final response = await http.post(
        Uri.parse(_apiUrl),
        headers: {
          'Content-Type': 'application/json',  // Tell server we're sending JSON
        },
        body: jsonEncode({
          'message': userMessage,  // The user's current message
          'conversationHistory': historyForApi,  // Previous messages for context
        }),
      );

      // Check if the request was successful (status code 200)
      if (response.statusCode == 200) {
        // Parse the JSON response
        final data = jsonDecode(response.body);

        // Extract the bot's response text
        // Using null-aware operator in case response structure changes
        final aiResponse = data['response'] as String?;

        // Return the bot's message, or a fallback if something's wrong
        return aiResponse ?? 'Sorry, I could not generate a response.';
      } else {
        // Server returned an error status code (400, 500, etc)
        // Return a user-friendly error message
        return 'Error: Failed to get response. Please try again.';
      }
    } catch (e) {
      // Network error, timeout, or other exception
      // Could be no internet, server down, etc.
      print('Error sending message: $e');
      return 'Error: Failed to get response. Please try again.';
    }
  }

}