import 'package:flutter/material.dart';

/// 进行中的票据卡片 - 使用背景图 机票样式.png
/// 每个文字位置独立基于背景图边界定位，互不关联
class TravelTicket extends StatelessWidget {
  final String code;
  final String from;
  final String to;
  final String passenger;
  final String date;
  final String duration;
  final String distance;

  const TravelTicket({
    super.key,
    required this.code,
    required this.from,
    required this.to,
    required this.passenger,
    required this.date,
    required this.duration,
    required this.distance,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final h = w / 2.9;
        return SizedBox(
          width: w,
          height: h,
          child: Stack(
            children: [
              // 背景图
              Positioned.fill(
                child: Image.asset('images/icon/机票样式.png', fit: BoxFit.fill),
              ),
              // CODE 值 - 独立定位：距左14%，距顶17%
              Positioned(
                left: w * 0.1,
                top: h * 0.15,
                child: SizedBox(
                  width: w * 0.50,
                  child: Text(
                    code,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: h * 0.065,
                      color: const Color(0xFF333333),
                      fontWeight: FontWeight.w500,
                      fontFamily: 'Microsoft YaHei',
                    ),
                  ),
                ),
              ),
              // FROM 值 - 居中对齐，最多5字/行，超10字缩小字号
              Positioned(
                left: w * 0.01,
                top: h * 0.44,
                child: SizedBox(
                  width: w * 0.34,
                  child: _LocationText(
                    text: from,
                    height: h,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              // TO 值 - 居中对齐，最多5字/行，超10字缩小字号
              Positioned(
                left: w * 0.43,
                top: h * 0.44,
                child: SizedBox(
                  width: w * 0.34,
                  child: _LocationText(
                    text: to,
                    height: h,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              // PASSENGER 值 - 独立定位：距左14%，距顶72%（上移）
              Positioned(
                left: w * 0.1,
                top: h * 0.83,
                child: SizedBox(
                  width: w * 0.30,
                  child: Text(
                    passenger,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: h * 0.05,
                      color: const Color(0xFF333333),
                      fontFamily: 'Microsoft YaHei',
                    ),
                  ),
                ),
              ),
              // DATE 值 - 独立定位：距左55%，距顶72%（上移）
              Positioned(
                left: w * 0.53,
                top: h * 0.83,
                child: SizedBox(
                  width: w * 0.20,
                  child: Text(
                    date,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: h * 0.05,
                      color: const Color(0xFF333333),
                      fontFamily: 'Microsoft YaHei',
                    ),
                  ),
                ),
              ),
              // Duration 值 - 独立定位：距左72%，距顶36%（左下移）
              Positioned(
                left: w * 0.73,
                top: h * 0.32,
                child: SizedBox(
                  width: w * 0.20,
                  child: Text(
                    duration,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: h * 0.065,
                      color: const Color(0xFF333333),
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Microsoft YaHei',
                    ),
                  ),
                ),
              ),
              // Total Mileage 值 - 独立定位：距左72%，距顶54%（左下移）
              Positioned(
                left: w * 0.73,
                top: h * 0.54,
                child: SizedBox(
                  width: w * 0.20,
                  child: Text(
                    distance,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: h * 0.065,
                      color: const Color(0xFF333333),
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Microsoft YaHei',
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// 已完成的票据卡片 - 使用背景图 票据.png
/// 每个文字位置独立基于背景图边界定位，互不关联
/// 高度比 TravelTicket 减少 10%（宽高比从 2.18 变为 2.42）
class CompletedTicket extends StatelessWidget {
  final String code;
  final String from;
  final String to;
  final String passenger;
  final String date;
  final String duration;
  final String distance;

  const CompletedTicket({
    super.key,
    required this.code,
    required this.from,
    required this.to,
    required this.passenger,
    required this.date,
    required this.duration,
    required this.distance,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        // 高度减少10%：原 h = w/2.18，现 h = w/2.18 * 0.9 = w/2.42
        final h = w / 2.9;
        return SizedBox(
          width: w,
          height: h,
          child: Stack(
            children: [
              // 背景图
              Positioned.fill(
                child: Image.asset('images/icon/票据.png', fit: BoxFit.fill),
              ),
              // CODE 值 - 独立定位：距左5%，距顶15%
              Positioned(
                left: w * 0.05,
                top: h * 0.2,
                child: SizedBox(
                  width: w * 0.60,
                  child: Text(
                    code,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: h * 0.06,
                      color: const Color(0xFF333333),
                      fontWeight: FontWeight.w500,
                      fontFamily: 'Microsoft YaHei',
                    ),
                  ),
                ),
              ),
              // FROM 值 - 独立定位：距左5%，距顶35%
              Positioned(
                left: w * 0.06,
                top: h * 0.41,
                child: SizedBox(
                  width: w * 0.36,
                  child: Text(
                    from,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: h * 0.09,
                      color: const Color(0xFF333333),
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Microsoft YaHei',
                    ),
                  ),
                ),
              ),
              // TO 值 - 独立定位：距左5%，距顶60%
              Positioned(
                left: w * 0.06,
                top: h * 0.65,
                child: SizedBox(
                  width: w * 0.36,
                  child: Text(
                    to,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: h * 0.09,
                      color: const Color(0xFF333333),
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Microsoft YaHei',
                    ),
                  ),
                ),
              ),
              // PASSENGER 值 - 独立定位：距左38%，距顶35%
              Positioned(
                left: w * 0.47,
                top: h * 0.48,
                child: SizedBox(
                  width: w * 0.36,
                  child: Text(
                    passenger,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: h * 0.06,
                      color: const Color(0xFF333333),
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Microsoft YaHei',
                    ),
                  ),
                ),
              ),
              // DATE 值 - 独立定位：距左58%，距顶35%
              Positioned(
                left: w * 0.69,
                top: h * 0.48,
                child: SizedBox(
                  width: w * 0.36,
                  child: Text(
                    date,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: h * 0.06,
                      color: const Color(0xFF333333),
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Microsoft YaHei',
                    ),
                  ),
                ),
              ),
              // Total Mileage 值 - 独立定位：距左38%，距顶60%
              Positioned(
                left: w * 0.47,
                top: h * 0.69,
                child: SizedBox(
                  width: w * 0.36,
                  child: Text(
                    distance,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: h * 0.06,
                      color: const Color(0xFF333333),
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Microsoft YaHei',
                    ),
                  ),
                ),
              ),
              // Duration 值 - 独立定位：距左58%，距顶60%
              Positioned(
                left: w * 0.69,
                top: h * 0.69,
                child: SizedBox(
                  width: w * 0.36,
                  child: Text(
                    duration,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: h * 0.06,
                      color: const Color(0xFF333333),
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Microsoft YaHei',
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// FROM/TO 专用文字组件：居中对齐，最多5字/行自动换行，超10字缩小字号
class _LocationText extends StatelessWidget {
  final String text;
  final double height;
  final TextAlign textAlign;

  const _LocationText({
    required this.text,
    required this.height,
    required this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    // 基础字号（<=10字时使用）
    final baseFontSize = height * 0.085;
    // 超过10字时缩小字号
    final fontSize = text.length > 10 ? baseFontSize * 0.7 : baseFontSize;
    // 容器宽度 = fontSize * 6，保证约5个中文字/行自动换行
    final containerWidth = fontSize * 6;

    return SizedBox(
      width: containerWidth,
      child: Text(
        text,
        textAlign: textAlign,
        style: TextStyle(
          fontSize: fontSize,
          color: const Color(0xFF333333),
          fontWeight: FontWeight.bold,
          fontFamily: 'Microsoft YaHei',
          height: 1.2,
        ),
      ),
    );
  }
}
