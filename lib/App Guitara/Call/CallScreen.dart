import 'package:flutter/material.dart';
import 'package:stream_video_flutter/stream_video_flutter.dart';

class CallScreen extends StatefulWidget {
  final Call call;

  const CallScreen({
    super.key,
    required this.call,
  });

  @override
  State<CallScreen> createState() => _CallScreenState();
}

class _CallScreenState extends State<CallScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamCallContainer(
        call: widget.call,
        callContentBuilder: (
            BuildContext context,
            Call call,
            CallState callState,
            ) {
          return StreamCallContent(
            call: call,
            callState: callState,
            callControlsBuilder: (
                BuildContext context,
                Call call,
                CallState callState,
                ) {
              final localParticipant = callState.localParticipant!;
              return StreamCallControls(
                options: [
                  /// Chat
                  // CallControlOption(
                  //   icon: const Icon(Icons.chat_outlined),
                  //   onPressed: () {
                  //   },
                  // ),
                  FlipCameraOption(
                    call: call,
                    localParticipant: localParticipant,
                  ),
                  AddReactionOption(
                    call: call,
                    localParticipant: localParticipant,
                  ),
                  ToggleMicrophoneOption(
                    call: call,
                    localParticipant: localParticipant,
                  ),
                  ToggleCameraOption(
                    call: call,
                    localParticipant: localParticipant,
                  ),
                  LeaveCallOption(
                    call: call,
                    onLeaveCallTap: () {
                      call.leave();
                      Navigator.pop(context);
                    },
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    widget.call.end();
    super.dispose();
  }
}