import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/came_late_controller.dart';

class CameLateScreen extends GetView<CameLateController> {
  const CameLateScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Came Late Requests'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Obx(
        () => controller.isLoading.value
            ? const Center(child: CircularProgressIndicator())
            : RefreshIndicator(
                onRefresh: controller.loadCameLateRequests,
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Submit Request Form
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.1),
                              spreadRadius: 1,
                              blurRadius: 10,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Submit New Request',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 16),

                            // Date Selection
                            InkWell(
                              onTap: () => controller.selectDate(context),
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.grey[300]!),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(
                                      Icons.calendar_today,
                                      color: Colors.orange,
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Obx(
                                        () => Text(
                                          controller.selectedDate.value.isEmpty
                                              ? 'Select Date'
                                              : controller.formatDate(
                                                  controller.selectedDate.value,
                                                ),
                                          style: TextStyle(
                                            color:
                                                controller
                                                    .selectedDate
                                                    .value
                                                    .isEmpty
                                                ? Colors.grey[600]
                                                : Colors.black87,
                                            fontSize: 16,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),

                            // Time Selection
                            InkWell(
                              onTap: () => controller.selectTime(context),
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.grey[300]!),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(
                                      Icons.access_time,
                                      color: Colors.orange,
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Obx(
                                        () => Text(
                                          controller.selectedTime.value.isEmpty
                                              ? 'Select Time'
                                              : controller.selectedTime.value,
                                          style: TextStyle(
                                            color:
                                                controller
                                                    .selectedTime
                                                    .value
                                                    .isEmpty
                                                ? Colors.grey[600]
                                                : Colors.black87,
                                            fontSize: 16,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),

                            // Reason Field
                            TextFormField(
                              controller: controller.reasonController,
                              maxLines: 3,
                              decoration: InputDecoration(
                                labelText: 'Reason for being late',
                                hintText: 'Please provide a detailed reason...',
                                prefixIcon: const Icon(Icons.edit_note),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                filled: true,
                                fillColor: Colors.grey[50],
                              ),
                            ),
                            const SizedBox(height: 16),

                            // Error Message
                            if (controller.errorMessage.value.isNotEmpty)
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(12),
                                margin: const EdgeInsets.only(bottom: 16),
                                decoration: BoxDecoration(
                                  color: Colors.red[50],
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(color: Colors.red[200]!),
                                ),
                                child: Text(
                                  controller.errorMessage.value,
                                  style: const TextStyle(color: Colors.red),
                                  textAlign: TextAlign.center,
                                ),
                              ),

                            // Submit Button
                            SizedBox(
                              width: double.infinity,
                              height: 48,
                              child: ElevatedButton(
                                onPressed: controller.submitCameLateRequest,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.orange,
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: const Text(
                                  'Submit Request',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Previous Requests
                      const Text(
                        'Previous Requests',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Requests List
                      controller.cameLateRequests.isEmpty
                          ? const Center(
                              child: Padding(
                                padding: EdgeInsets.all(32),
                                child: Text(
                                  'No requests found',
                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            )
                          : ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: controller.cameLateRequests.length,
                              itemBuilder: (context, index) {
                                final request =
                                    controller.cameLateRequests[index];
                                final statusColor = controller.getStatusColor(
                                  request.status,
                                );

                                return Card(
                                  margin: const EdgeInsets.only(bottom: 8),
                                  child: ListTile(
                                    leading: CircleAvatar(
                                      backgroundColor: statusColor == 'green'
                                          ? Colors.green[100]
                                          : statusColor == 'red'
                                          ? Colors.red[100]
                                          : Colors.orange[100],
                                      child: Icon(
                                        statusColor == 'green'
                                            ? Icons.check_circle
                                            : statusColor == 'red'
                                            ? Icons.cancel
                                            : Icons.schedule,
                                        color: statusColor == 'green'
                                            ? Colors.green[600]
                                            : statusColor == 'red'
                                            ? Colors.red[600]
                                            : Colors.orange[600],
                                      ),
                                    ),
                                    title: Text(
                                      controller.formatDate(request.date),
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    subtitle: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text('Time: ${request.date}'),
                                        Text('Reason: ${request.fileName}'),
                                      ],
                                    ),
                                    trailing: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: statusColor == 'green'
                                            ? Colors.green[100]
                                            : statusColor == 'red'
                                            ? Colors.red[100]
                                            : Colors.orange[100],
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Text(
                                        request.status.toUpperCase(),
                                        style: TextStyle(
                                          color: statusColor == 'green'
                                              ? Colors.green[700]
                                              : statusColor == 'red'
                                              ? Colors.red[700]
                                              : Colors.orange[700],
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}
