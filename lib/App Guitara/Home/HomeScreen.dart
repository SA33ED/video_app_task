import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stream_video_flutter/stream_video_flutter.dart';
import '../../Components/Components.dart';
import '../../Components/PrintStatements.dart';
import '../../Constants/colors.dart';
import '../Call/CallScreen.dart';

class HomeScreen extends StatefulWidget {
  final StreamVideo client;

  const HomeScreen({super.key, required this.client});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Video Call App'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Welcome to Guitara Video Call',
              style: TextStyle(
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.mainColor1,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(
              height: 36.h,
            ),
            Center(
              child: _isLoading
                  ? const Loading()
                  : Button(
                      function: _joinCall,
                      text: 'Join Call',
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _joinCall() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final call = widget.client.makeCall(
        type: 'default',
        id: 'test-room',
      );

      await call.join();

      if (mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CallScreen(call: call),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        printt.error('Error joining call: ${e.toString()}');
        CustomSnackbar.show(
          context,
          'Error joining call, please try again later.',
          isError: true,
          icon: Icons.error,
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }
}
