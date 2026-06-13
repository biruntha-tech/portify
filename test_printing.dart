import 'package:flutter/material.dart';
import 'package:printing/printing.dart';

void main() async {
  await Printing.convertHtml(html: '<html></html>');
}