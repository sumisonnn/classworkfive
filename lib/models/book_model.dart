import 'package:classworkfive/models/auther_model.dart';

class BookModel {
  final String bookId;       
  final String bookName;
  final String isbnNo;
  final double bookPrice;
  final AuthorModel author;  

  BookModel({
    required this.bookId,
    required this.bookName,
    required this.isbnNo,
    required this.bookPrice,
    required this.author,
  });
}