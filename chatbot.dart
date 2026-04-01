import 'package:flutter/material.dart';

class ChatbotConversationPage extends StatefulWidget {
  const ChatbotConversationPage({Key? key}) : super(key: key);

  @override
  State<ChatbotConversationPage> createState() => _ChatbotConversationPageState();
}

class _ChatbotConversationPageState extends State<ChatbotConversationPage> {
  int _selectedIndex = 2; // Chat is selected
  late TextEditingController _messageController;
  late ScrollController _scrollController;
  
  final List<Map<String, dynamic>> messages = [];

  final List<Map<String, String>> quickOptions = [
    {'icon': '💄', 'label': 'Recommend products'},
    {'icon': '✨', 'label': 'Skincare routine'},
    {'icon': '🎨', 'label': 'Find my shade'},
    {'icon': '👩', 'label': 'Haircare tips'},
  ];

  @override
  void initState() {
    super.initState();
    _messageController = TextEditingController();
    _scrollController = ScrollController();
    
    // Initialize with welcome message
    messages.add({
      'type': 'assistant',
      'text': 'Hi! I\'m your AI Beauty Assistant 💄. How can I help you today?',
      'timestamp': '12:42 AM',
    });
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    Future.delayed(Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Header
          _buildHeader(),
          
          // Messages and Quick Options
          Expanded(
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                children: [
                  // Quick Options Grid
                  _buildQuickOptionsGrid(),
                  
                  // Chat Messages
                  _buildChatMessages(),
                  
                  SizedBox(height: 16),
                ],
              ),
            ),
          ),
          
          // Message Input
          _buildMessageInput(),
          
          // Footer text
          _buildFooterText(),
        ],
      ),
      bottomNavigationBar: _buildBottomNavigation(),
    );
  }

  // Header Widget
  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey[300]!, width: 1),
        ),
      ),
      child: Row(
        children: [
          IconButton(
            icon: Icon(Icons.arrow_back, size: 28),
            onPressed: () => Navigator.pop(context),
            padding: EdgeInsets.zero,
            constraints: BoxConstraints(),
          ),
          SizedBox(width: 12),
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Color(0xFFE91E63),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.star, color: Colors.white, size: 16),
          ),
          SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'Beauty Assistant',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(width: 6),
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: Color(0xFF4CAF50),
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ),
              Text(
                'Online',
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFF4CAF50),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Quick Options Grid
  Widget _buildQuickOptionsGrid() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: GridView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.3,
        ),
        itemCount: quickOptions.length,
        itemBuilder: (context, index) {
          return _buildQuickOptionCard(
            icon: quickOptions[index]['icon']!,
            label: quickOptions[index]['label']!,
            onTap: () {
              _sendMessage(quickOptions[index]['label']!);
            },
          );
        },
      ),
    );
  }

  // Quick Option Card
  Widget _buildQuickOptionCard({
    required String icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey[200]!, width: 1),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              icon,
              style: TextStyle(fontSize: 32),
            ),
            SizedBox(height: 12),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.grey[800],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Chat Messages
  Widget _buildChatMessages() {
    if (messages.isEmpty) {
      return SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ...messages.map((message) {
            if (message['type'] == 'assistant') {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildAssistantMessage(
                    text: message['text'],
                    timestamp: message['timestamp'],
                  ),
                  SizedBox(height: 16),
                ],
              );
            } else {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _buildUserMessage(
                    text: message['text'],
                    timestamp: message['timestamp'],
                  ),
                  SizedBox(height: 16),
                ],
              );
            }
          }).toList(),
        ],
      ),
    );
  }

  // Assistant Message Bubble
  Widget _buildAssistantMessage({
    required String text,
    required String timestamp,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Color(0xFFE91E63),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Icon(Icons.star, color: Colors.white, size: 20),
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  text,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[800],
                    height: 1.5,
                  ),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.only(left: 52),
          child: Text(
            timestamp,
            style: TextStyle(
              fontSize: 11,
              color: Colors.grey[500],
            ),
          ),
        ),
      ],
    );
  }

  // User Message Bubble
  Widget _buildUserMessage({
    required String text,
    required String timestamp,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Flexible(
              child: Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Color(0xFFE91E63),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  text,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white,
                    height: 1.5,
                  ),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.only(right: 16),
          child: Text(
            timestamp,
            style: TextStyle(
              fontSize: 11,
              color: Colors.grey[500],
            ),
          ),
        ),
      ],
    );
  }

  // Message Input Widget
  Widget _buildMessageInput() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(24),
              ),
              child: TextField(
                controller: _messageController,
                decoration: InputDecoration(
                  hintText: 'Type your message...',
                  hintStyle: TextStyle(color: Colors.grey[500]),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
                maxLines: null,
              ),
            ),
          ),
          SizedBox(width: 12),
          GestureDetector(
            onTap: () {
              if (_messageController.text.isNotEmpty) {
                _sendMessage(_messageController.text);
              }
            },
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.send,
                color: Colors.grey[700],
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Footer Text
  Widget _buildFooterText() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Text(
        'AI-powered beauty recommendations',
        style: TextStyle(
          fontSize: 12,
          color: Colors.grey[500],
        ),
      ),
    );
  }

  // Send Message
  void _sendMessage(String message) {
    setState(() {
      // Add user message
      messages.add({
        'type': 'user',
        'text': message,
        'timestamp': _getCurrentTime(),
      });
    });

    _messageController.clear();
    _scrollToBottom();

    // Simulate assistant response
    Future.delayed(Duration(milliseconds: 800), () {
      setState(() {
        String assistantResponse = _getAssistantResponse(message);
        messages.add({
          'type': 'assistant',
          'text': assistantResponse,
          'timestamp': _getCurrentTime(),
        });
      });
      _scrollToBottom();
    });
  }

  // Get Assistant Response
  String _getAssistantResponse(String userMessage) {
    final lowerMessage = userMessage.toLowerCase();

    if (lowerMessage.contains('skincare routine')) {
      return 'Here\'s a perfect routine for you:\n\n1. Morning:\n• Gentle cleanser\n• Vitamin C serum\n• Moisturizer with SPF\n\n2. Night:\n• Cleansing oil\n• Hydrating toner\n• Night cream';
    } else if (lowerMessage.contains('recommend products')) {
      return 'Based on your skin analysis, I recommend:\n\n1. The Ordinary Hydrating Serum - ₹1299\n2. Minimalist Niacinamide Solution - ₹599\n3. Plum Dark Spot Corrector - ₹849\n\nWould you like to add any of these to your cart?';
    } else if (lowerMessage.contains('find my shade')) {
      return 'Let\'s find your perfect lipstick shade! 💄\n\nTell me:\n• Your skin tone (fair, medium, dark)\n• Your undertone (warm, cool, neutral)\n• Your preference (bold, nude, berry, pink)';
    } else if (lowerMessage.contains('haircare tips')) {
      return 'Here are my top haircare tips for you:\n\n1. Use a sulfate-free shampoo\n2. Deep condition weekly\n3. Minimize heat styling\n4. Get regular trims\n5. Use UV protection spray';
    } else {
      return 'That\'s a great question! How can I help you with beauty and skincare advice? I can help you find products, create routines, and more! 😊';
    }
  }

  // Get Current Time
  String _getCurrentTime() {
    final now = DateTime.now();
    return '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')} ${now.hour >= 12 ? 'PM' : 'AM'}';
  }

  // Bottom Navigation Bar with Chat highlighted
  Widget _buildBottomNavigation() {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: Colors.grey[300]!, width: 1),
        ),
      ),
      child: BottomNavigationBar(
        currentIndex: _selectedIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Color(0xFFE91E63),
        unselectedItemColor: Colors.grey[600],
        showSelectedLabels: true,
        showUnselectedLabels: true,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
          _handleNavigation(index);
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Badge(
              label: Text('0'),
              child: Icon(Icons.shopping_bag_outlined),
            ),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_bubble),
            label: 'Chat',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: 'Wishlist',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  // Handle Navigation
  void _handleNavigation(int index) {
    switch (index) {
      case 0:
        Navigator.pushNamed(context, '/home');
        break;
      case 1:
        Navigator.pushNamed(context, '/cart');
        break;
      case 2:
        // Stay on chat
        break;
      case 3:
        Navigator.pushNamed(context, '/wishlist');
        break;
      case 4:
        Navigator.pushNamed(context, '/profile');
        break;
    }
  }
}