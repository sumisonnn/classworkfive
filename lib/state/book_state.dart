import 'package:classworkfive/models/book_model.dart';
class BookState {
  final bool isLoading;
  final List<BookModel> lstBooks;

  BookState({
    this.isLoading = false,
    this.lstBooks = const [],
  });

  BookState copyWith({
    bool? isLoading,
    List<BookModel>? lstBooks,
  }) {
    return BookState(
      isLoading: isLoading ?? this.isLoading,
      lstBooks: lstBooks ?? this.lstBooks,
    );
  }
}