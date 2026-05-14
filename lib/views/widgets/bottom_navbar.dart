import 'package:flutter/material.dart';
import 'package:gemini_app/views/screens/gemini_live.dart';
import 'package:gemini_app/views/widgets/bottom_model_sheets.dart';

class CustomBottomNavbar extends StatefulWidget {
  const CustomBottomNavbar({super.key, required this.onSendMessage});

  final Function(String) onSendMessage;

  @override
  State<CustomBottomNavbar> createState() => _CustomBottomNavbarState();
}

class _CustomBottomNavbarState extends State<CustomBottomNavbar> {
  bool _isSendEnable = false;
  final TextEditingController prompt = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
          boxShadow: [
            BoxShadow(offset: Offset(0, 5), blurRadius: 16, color: Colors.grey),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 8),
              child: TextField(
                controller: prompt,
                cursorColor: Colors.blueAccent.withValues(alpha: 0.75),
                decoration: InputDecoration(
                  hintText: "Ask Gemini",
                  hintStyle: TextStyle(color: Colors.grey),
                  border: InputBorder.none,
                ),
                onChanged: (value) {
                  if (value.isNotEmpty && !_isSendEnable) {
                    setState(() {
                      _isSendEnable = true;
                    });
                  }
                  if (value.isEmpty && _isSendEnable) {
                    setState(() {
                      _isSendEnable = false;
                    });
                  }
                },
              ),
            ),
            Row(
              children: [
                IconButton(
                  onPressed: () {
                    BottomModelSheets.plusOptionsBottomSheet(context);
                  },
                  icon: Icon(Icons.add),
                ),
                IconButton(
                  onPressed: () {
                    BottomModelSheets.showQuickPromptBottomSheet(context);
                  },
                  icon: Icon(Icons.style_outlined),
                ),
                Spacer(),
                _buildActionButton(
                  isIcon: false,
                  child: Text(
                    "2.5 Flash",
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 14.0,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  onTap: () {
                    BottomModelSheets.showListOfModelsBottomSheet(context);
                  },
                ),
                if (!_isSendEnable)
                  _buildActionButton(
                    isIcon: true,
                    child: Icon(Icons.mic, color: Colors.white70, size: 24),
                    onTap: () {},
                  ),
                if (!_isSendEnable)
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => GeminiLiveScreen(),
                        ),
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      padding: const EdgeInsets.all(8),
                      child: Icon(
                        Icons.graphic_eq,
                        color: Colors.white70,
                        size: 24,
                      ),
                    ),
                  ),
                if (_isSendEnable)
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    padding: const EdgeInsets.all(8),
                    child: GestureDetector(
                      onTap: () {
                        widget.onSendMessage(prompt.text);
                        prompt.clear();
                        setState(() {
                          _isSendEnable = false;
                        });
                      },
                      child: Icon(
                        Icons.send_rounded,
                        color: Colors.white70,
                        size: 24,
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required Widget child,
    required bool isIcon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(right: 8),
        padding: EdgeInsets.symmetric(vertical: 8, horizontal: isIcon ? 8 : 16),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.white12),
          borderRadius: BorderRadius.circular(30),
          color: Colors.black,
        ),
        child: child,
      ),
    );
  }
}
