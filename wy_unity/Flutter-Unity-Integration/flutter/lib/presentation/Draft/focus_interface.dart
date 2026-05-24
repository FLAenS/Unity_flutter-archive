import 'package:flutter/material.dart';

class FocusInterface extends StatefulWidget {
  final VoidCallback onClose;

  const FocusInterface({required this.onClose});

  @override
  _FocusInterfaceState createState() => _FocusInterfaceState();
}

class _FocusInterfaceState extends State<FocusInterface> {
  int _currentPage = 0;
  final PageController _pageController = PageController();
  final List<int> _timeOptions = [0, 15, 30, 45, 60, 75, 120];
  int _selectedTime = 25;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.9,
      height: MediaQuery.of(context).size.height * 0.7,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 20,
            spreadRadius: 5,
          )
        ],
      ),
      child: Column(
        children: [
          // 头部关闭按钮
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: widget.onClose,
                ),
              ],
            ),
          ),

          // 页面内容区域
          Expanded(
            child: PageView(
              controller: _pageController,
              onPageChanged: (index) => setState(() => _currentPage = index),
              children: [
                _buildPlantingInterface(),
                _buildClockInterface(),
              ],
            ),
          ),

          // 页面指示器
          _buildPageIndicator(),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildPageIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(2, (index) {
        return Container(
          width: 8,
          height: 8,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: _currentPage == index ? Colors.green[300] : Colors.grey[300],
          ),
        );
      }),
    );
  }

  // 种植界面
  Widget _buildPlantingInterface() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            '选择种子',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.green[800],
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                childAspectRatio: 1.2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
              ),
              itemCount: 6,
              itemBuilder: (context, index) => _buildSeedCard(index),
            ),
          ),
          _buildTimeSelector(),
          const SizedBox(height: 20),
          _buildStartButton(),
        ],
      ),
    );
  }

  Widget _buildSeedCard(int index) {
    bool unlocked = index < 2; // 示例解锁逻辑
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: unlocked ? Colors.green[50] : Colors.grey[200],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            unlocked
                ? const Icon(Icons.spa, size: 40, color: Colors.green)
                : const Icon(Icons.lock, size: 30, color: Colors.grey),
            if (unlocked) const SizedBox(height: 8),
            if (unlocked)
              Text(
                '${_timeOptions[index]}分钟',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.green[800],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '专注时长',
          style: TextStyle(
            fontSize: 16,
            color: Colors.green[800],
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 60,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: _timeOptions.length,
            itemBuilder: (context, index) =>
                _buildTimeOption(_timeOptions[index]),
          ),
        ),
      ],
    );
  }

  Widget _buildTimeOption(int minutes) {
    bool isSelected = _selectedTime == minutes;
    return GestureDetector(
      onTap: () => setState(() => _selectedTime = minutes),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.symmetric(horizontal: 4),
        width: 60,
        decoration: BoxDecoration(
          color: isSelected ? Colors.green[100] : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? Colors.green : Colors.grey[300]!,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Center(
          child: Text(
            '$minutes',
            style: TextStyle(
              fontSize: 18,
              color: isSelected ? Colors.green[800] : Colors.grey[600],
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStartButton() {
    return ElevatedButton(
      onPressed: _startFocusSession,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.green[400],
        padding: EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: const Text(
        '开始专注',
        style: TextStyle(
          fontSize: 16,
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildSeedItem(bool unlocked) {
    return Container(
      margin: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: unlocked ? Colors.green[100] : Colors.grey[300],
      ),
      child: unlocked ? const Icon(Icons.spa) : const Icon(Icons.lock),
    );
  }

  Widget _buildClockInterface() {
    return const Placeholder();
  }

  void _startFocusSession() {}
}
