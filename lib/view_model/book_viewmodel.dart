import 'package:classworkfive/models/auther_model.dart';
import 'package:classworkfive/models/book_model.dart';
import 'package:classworkfive/state/book_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

 
final authorListProvider = Provider<List<AuthorModel>>((ref) {
  final uuid = Uuid();
  return [
    AuthorModel(authorId: uuid.v4(), authorName: 'J.K. Rowling'),
    AuthorModel(authorId: uuid.v4(), authorName: 'George R.R. Martin'),
    AuthorModel(authorId: uuid.v4(), authorName: 'Stephen King'),
    AuthorModel(authorId: uuid.v4(), authorName: 'Agatha Christie'),
    AuthorModel(authorId: uuid.v4(), authorName: 'Leo Tolstoy'),
  ];
});


final bookViewModelProvider =
    NotifierProvider<BookViewModel, BookState>(() => BookViewModel());

class BookViewModel extends Notifier<BookState> {
  final _uuid =  Uuid();

  @override
  BookState build() => BookState();


  Future<void> addBook({
    required String bookName,
    required String isbnNo,
    required double bookPrice,
    required AuthorModel author,
  }) async {
    state = state.copyWith(isLoading: true);
    await Future.delayed(const Duration(seconds: 2));

    final newBook = BookModel(
      bookId: _uuid.v4(),      
      bookName: bookName,
      isbnNo: isbnNo,
      bookPrice: bookPrice,
      author: author,
    );

    final List<BookModel> updated = [...state.lstBooks, newBook];
    state = state.copyWith(isLoading: false, lstBooks: updated);
  }

 
  Future<void> removeBook(int index) async {
    final List<BookModel> updated = [...state.lstBooks];
    updated.removeAt(index);
    state = state.copyWith(lstBooks: updated);
  }
}