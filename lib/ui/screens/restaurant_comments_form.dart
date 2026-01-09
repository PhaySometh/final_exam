import 'package:final_exam/models/restaurant_comment.dart';
import 'package:flutter/material.dart';

class RestaurantCommentsForm extends StatefulWidget {
  const RestaurantCommentsForm({super.key, required this.onSubmit});

  final Function(RestaurantComment) onSubmit;

  @override
  State<RestaurantCommentsForm> createState() => _RestaurantCommentsFormState();
}

class _RestaurantCommentsFormState extends State<RestaurantCommentsForm> {
  final _formKey = GlobalKey<FormState>();
  final List<int> rating = [0, 1, 2, 3, 4, 5];
  int? selectedRating;
  final TextEditingController feedbackController = TextEditingController();

  @override
  void dispose() {
    feedbackController.dispose();
    super.dispose();
  }

  void submitForm() {
    if (_formKey.currentState!.validate()) {
      final comment = RestaurantComment(
        star: selectedRating!,
        feedback: feedbackController.text,
      );
      widget.onSubmit(comment);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Center(
            child: Text('How was your dinner?', style: TextStyle(fontSize: 30)),
          ),
          const SizedBox(height: 20),
          Form(
            key: _formKey,
            child: Column(
              children: [
                DropdownButtonFormField<int>(
                  decoration: const InputDecoration(
                    labelText: 'Rating',
                    border: OutlineInputBorder(),
                  ),
                  value: selectedRating,
                  items: rating.map((rating) {
                    return DropdownMenuItem<int>(
                      value: rating,
                      child: Row(
                        children: [
                          Text('$rating'),
                          const SizedBox(width: 5),
                          const Icon(Icons.star, color: Colors.amber),
                        ],
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedRating = value;
                    });
                  },
                  validator: (value) {
                    if (value == null) {
                      return 'Please select a rating';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                // Interactive star rating
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (index) {
                    final starValue = index + 1;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedRating = starValue;
                        });
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: Icon(
                          Icons.star,
                          size: 40,
                          color:
                              selectedRating != null &&
                                  starValue <= selectedRating!
                              ? Colors.amber
                              : Colors.grey[300],
                        ),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: feedbackController,
                  decoration: const InputDecoration(
                    labelText: 'Feedback',
                    hintText: 'Enter your feedback here',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 1,
                  maxLength: 50,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your feedback';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: submitForm,
                    child: const Text('Submit'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
