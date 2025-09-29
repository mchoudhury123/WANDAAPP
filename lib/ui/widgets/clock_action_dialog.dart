import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/clock_record_model.dart';
import '../../features/schedule/providers/clock_records_provider.dart';

class ClockActionDialog extends ConsumerStatefulWidget {
  final ClockStatusModel? currentStatus;

  const ClockActionDialog({
    super.key,
    this.currentStatus,
  });

  @override
  ConsumerState<ClockActionDialog> createState() => _ClockActionDialogState();
}

class _ClockActionDialogState extends ConsumerState<ClockActionDialog> {
  final TextEditingController _notesController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  List<ClockActionOption> _getAvailableActions() {
    final status = widget.currentStatus;
    
    if (status == null || !status.isOnShift) {
      // Not on shift - can start shift (always available)
      return [
        ClockActionOption(
          action: ClockActionType.startShift,
          title: 'Clock In',
          subtitle: 'Start your work time',
          icon: Icons.work,
          color: Colors.green,
          gradient: const LinearGradient(
            colors: [Colors.green, Color(0xFF4CAF50)],
          ),
        ),
      ];
    } else if (status.isOnShift && !status.isOnBreak) {
      // On shift, not on break - can end shift or start break
      return [
        ClockActionOption(
          action: ClockActionType.startBreak,
          title: 'Start Break',
          subtitle: 'Take a break',
          icon: Icons.coffee,
          color: Colors.blue,
          gradient: const LinearGradient(
            colors: [Colors.blue, Color(0xFF2196F3)],
          ),
        ),
        ClockActionOption(
          action: ClockActionType.endShift,
          title: 'Clock Out',
          subtitle: 'End your work time',
          icon: Icons.work_off,
          color: Colors.orange,
          gradient: const LinearGradient(
            colors: [Colors.orange, Color(0xFFFF9800)],
          ),
        ),
      ];
    } else {
      // On shift and on break - can only end break
      return [
        ClockActionOption(
          action: ClockActionType.endBreak,
          title: 'End Break',
          subtitle: 'Return to work',
          icon: Icons.work,
          color: Colors.purple,
          gradient: const LinearGradient(
            colors: [Colors.purple, Color(0xFF9C27B0)],
          ),
        ),
      ];
    }
  }

  Future<void> _performAction(ClockActionType action) async {
    if (_isLoading) return;

    setState(() {
      _isLoading = true;
    });

    try {
      await ref.read(clockActionProvider.notifier).performClockAction(
        action,
        notes: _notesController.text.trim().isEmpty ? null : _notesController.text.trim(),
      );

      if (mounted) {
        Navigator.of(context).pop();
        
        // Show success message
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_getSuccessMessage(action)),
            backgroundColor: _getActionColor(action),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: ${e.toString()}'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
      }
    }
  }

  String _getSuccessMessage(ClockActionType action) {
    switch (action) {
      case ClockActionType.startShift:
        return '✅ Clocked in successfully!';
      case ClockActionType.endShift:
        return '✅ Clocked out successfully!';
      case ClockActionType.startBreak:
        return '✅ Break started successfully!';
      case ClockActionType.endBreak:
        return '✅ Break ended successfully!';
    }
  }

  Color _getActionColor(ClockActionType action) {
    switch (action) {
      case ClockActionType.startShift:
        return Colors.green;
      case ClockActionType.endShift:
        return Colors.orange;
      case ClockActionType.startBreak:
        return Colors.blue;
      case ClockActionType.endBreak:
        return Colors.purple;
    }
  }

  @override
  Widget build(BuildContext context) {
    final availableActions = _getAvailableActions();

    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        width: MediaQuery.of(context).size.width * 0.9,
        constraints: const BoxConstraints(maxWidth: 400),
        decoration: BoxDecoration(
          color: const Color(0xFF1A1A2E),
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF4FC3F7), Color(0xFF9C27B0)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.access_time,
                    color: Colors.white,
                    size: 28,
                  ),
                  const SizedBox(width: 16),
                  const Expanded(
                    child: Text(
                      'Clock Action',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: _isLoading ? null : () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close, color: Colors.white),
                  ),
                ],
              ),
            ),
            
            // Content - Wrapped in Flexible and SingleChildScrollView
            Flexible(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Current Status
                  if (widget.currentStatus != null) ...[
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.white.withOpacity(0.1),
                            Colors.white.withOpacity(0.05),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.2),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            widget.currentStatus!.isOnShift
                                ? (widget.currentStatus!.isOnBreak ? Icons.coffee : Icons.work)
                                : Icons.work_off,
                            color: widget.currentStatus!.isOnShift
                                ? (widget.currentStatus!.isOnBreak ? Colors.blue : Colors.green)
                                : Colors.grey,
                            size: 24,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Current Status',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.white.withOpacity(0.7),
                                  ),
                                ),
                                Text(
                                  widget.currentStatus!.isOnShift
                                      ? (widget.currentStatus!.isOnBreak ? 'On Break' : 'On Shift')
                                      : 'Off Shift',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                  
                  // Action Buttons
                  const Text(
                    'Choose Action',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  ...availableActions.map((option) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _buildActionButton(option),
                  )),
                  
                  const SizedBox(height: 24),
                  
                  // Notes Section
                  const Text(
                    'Notes (Optional)',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 12),
                  
                  TextField(
                    controller: _notesController,
                    enabled: !_isLoading,
                    maxLines: 3,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Add any notes about this clock action...',
                      hintStyle: TextStyle(color: Colors.white.withOpacity(0.5)),
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.1),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.white.withOpacity(0.2)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.white.withOpacity(0.2)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Color(0xFF4FC3F7)),
                      ),
                    ),
                  ),
                ],
              ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(ClockActionOption option) {
    return Container(
      width: double.infinity,
      height: 72,
      decoration: BoxDecoration(
        gradient: option.gradient,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: option.color.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: _isLoading ? null : () => _performAction(option.action),
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    option.icon,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Flexible(
                        child: Text(
                          option.title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                      ),
                      Flexible(
                        child: Text(
                          option.subtitle,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.white.withOpacity(0.8),
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                      ),
                    ],
                  ),
                ),
                if (_isLoading)
                  const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                else
                  const Icon(
                    Icons.arrow_forward_ios,
                    color: Colors.white,
                    size: 20,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ClockActionOption {
  final ClockActionType action;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final LinearGradient gradient;

  ClockActionOption({
    required this.action,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.gradient,
  });
}
