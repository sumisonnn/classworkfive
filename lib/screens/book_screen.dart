import 'package:classworkfive/models/auther_model.dart';
import 'package:classworkfive/view_model/book_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class BookScreen extends ConsumerStatefulWidget {
  const BookScreen({super.key});

  @override
  ConsumerState<BookScreen> createState() => _BookScreenState();
}

class _BookScreenState extends ConsumerState<BookScreen> {
  
  final _bookNameController = TextEditingController();
  final _isbnController = TextEditingController();
  final _priceController = TextEditingController();
  AuthorModel? _selectedAuthor;
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _bookNameController.dispose();
    _isbnController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  
  void _handleAddBook() {
    final formState = _formKey.currentState;
    if (formState == null) return;

    if (formState.validate()) {
      if (_selectedAuthor == null) return; 

      ref.read(bookViewModelProvider.notifier).addBook(
            bookName: _bookNameController.text.trim(),
            isbnNo: _isbnController.text.trim(),
            bookPrice: double.parse(_priceController.text.trim()),
            author: _selectedAuthor!,
          );

      
      _bookNameController.clear();
      _isbnController.clear();
      _priceController.clear();
      formState.reset();
      setState(() => _selectedAuthor = null);
    }
  }

  
  InputDecoration _inputDecoration(String label, String hint, IconData icon) {
    return InputDecoration(
      labelText: label,
      labelStyle:TextStyle(color: Colors.white70),
      hintText: hint,
      hintStyle:TextStyle(color: Colors.white38),
      filled: true,
      fillColor: Colors.white.withValues(alpha: 0.15),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      prefixIcon: Icon(icon, color: Colors.white70),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bookState = ref.watch(bookViewModelProvider);
    final authors = ref.watch(authorListProvider);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.indigo.shade900,
              Colors.indigo.shade500,
              Colors.blue.shade300,
            ],
          ),
        ),
        child: SafeArea(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon:Icon(Icons.arrow_back, color: Colors.white),
                      ),
                      SizedBox(width: 8),
                      Text(
                        'Classwork 5 Hamro Books',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: Colors.white,fontWeight: FontWeight.bold,
                            ),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: [
                        TextFormField(
                          controller: _bookNameController,
                          style: TextStyle(color: Colors.white),
                          decoration: _inputDecoration(
                              'Book Name', 'Enter book name', Icons.book),
                          validator: (v) => (v == null || v.trim().isEmpty)
                              ? 'Please enter book name'
                              : null,
                        ),
                        SizedBox(height: 16),
                        TextFormField(
                          controller: _isbnController,
                          style:TextStyle(color: Colors.white),
                          decoration: _inputDecoration(
                              'ISBN No', 'Enter ISBN number', Icons.numbers),
                          validator: (v) => (v == null || v.trim().isEmpty)
                              ? 'Please enter ISBN number'
                              : null,
                        ),
                        SizedBox(height: 16),
                        TextFormField(
                          controller: _priceController,
                          style:TextStyle(color: Colors.white),
                          keyboardType:TextInputType.numberWithOptions(
                              decimal: true),
                          decoration: _inputDecoration(
                              'Book Price', 'Enter price', Icons.attach_money),
                          validator: (v) {
                            if (v == null || v.trim().isEmpty) {
                              return 'Please enter price';
                            }
                            if (double.tryParse(v.trim()) == null) {
                              return 'Please enter a valid number';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 16),
                        DropdownButtonFormField<AuthorModel>(
                          initialValue: _selectedAuthor,
                          dropdownColor: Colors.indigo.shade700,
                          style:TextStyle(color: Colors.white),
                          decoration: _inputDecoration(
                              'Author', 'Select author', Icons.person),
                          hint:Text(
                            'Select author',
                            style: TextStyle(color: Colors.white38),
                          ),
                          items: authors
                              .map((author) => DropdownMenuItem<AuthorModel>(
                                    value: author,
                                    child: Text(author.authorName),
                                  ))
                              .toList(),
                          validator: (v) =>
                              _selectedAuthor == null ? 'Please select author' : null,
                          onChanged: (value) =>
                              setState(() => _selectedAuthor = value),
                        ),
                        SizedBox(height: 24),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed:
                                bookState.isLoading ? null : _handleAddBook,
                            icon: bookState.isLoading
                                ?SizedBox(
                                    width: 18,
                                    height: 18,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.white,
                                    ),
                                  )
                                :Icon(Icons.add),
                            label: Text(
                                bookState.isLoading ? 'Adding...' : 'Add Book'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              foregroundColor: Colors.white,
                              padding:
                                  const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 24),
                        bookState.lstBooks.isEmpty
                            ? const Padding(
                                padding: EdgeInsets.only(top: 32),
                                child: Center(
                                  child: Column(
                                    children: [
                                      Icon(Icons.menu_book_outlined,
                                          color: Colors.white38, size: 64),
                                      SizedBox(height: 12),
                                      Text(
                                        'No Books Added Yet',
                                        style:TextStyle(color: Colors.white54,fontSize: 16),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                            : ListView.builder(
                                shrinkWrap: true,
                                physics:NeverScrollableScrollPhysics(),
                                itemCount: bookState.lstBooks.length,
                                itemBuilder: (context, index) {
                                  final book = bookState.lstBooks[index];
                                  return Card(
                                    color:Colors.white.withValues(alpha: 0.15),
                                    margin: const EdgeInsets.only(bottom: 10),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: ListTile(
                                      leading: CircleAvatar(
                                        backgroundColor: Colors.white
                                            .withValues(alpha: 0.2),
                                        child: Text(
                                          book.bookName[0].toUpperCase(),
                                          style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                      title: Text(
                                        book.bookName,
                                        style:TextStyle(color: Colors.white,fontWeight: FontWeight.bold),
                                      ),
                                      subtitle: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'ISBN: ${book.isbnNo}',
                                            style:TextStyle(color: Colors.white60),
                                          ),
                                          Text(
                                            'Price: \$${book.bookPrice.toStringAsFixed(2)}  •  ${book.author.authorName}',
                                            style:TextStyle(color: Colors.white60),
                                          ),
                                          // 
                                        ],
                                      ),
                                      isThreeLine: true,
                                      trailing: IconButton(
                                        onPressed: () => ref.read(bookViewModelProvider.notifier).removeBook(index),
                                        icon:Icon(Icons.delete,color: Colors.redAccent),
                                      ),
                                    ),
                                  );
                                },
                              ),
                        SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}