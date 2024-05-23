import 'package:flutter/material.dart';
import 'package:wahaj/Services/utils.dart';

class PermissionWarning extends StatefulWidget {
  const PermissionWarning({super.key});

  @override
  State<PermissionWarning> createState() => _PermissionWarningState();
}

class _PermissionWarningState extends State<PermissionWarning> {

  Future<void> _retryRequestPermission() async {
    final hasGranted = await checkPermission();

    if(!hasGranted) {
      _retryRequestPermission();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              'Grant storage permission to continue',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.blueGrey, fontSize: 18),
            ),
          ),
          const SizedBox(height: 32),
          TextButton(
            onPressed: _retryRequestPermission,
            child: const Text(
              'Retry',
              style: TextStyle(
                color: Colors.blue,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }
}