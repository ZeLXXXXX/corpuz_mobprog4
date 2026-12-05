import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:corpuz_comprog1/models/post_data.dart';
import 'package:corpuz_comprog1/screens/notification_screen.dart';
import 'package:corpuz_comprog1/widgets/newsfeed_card.dart';

void main() {
  testWidgets('like button toggles the post like count', (tester) async {
    final post = PostData(
      id: 'test-post',
      userName: 'Test user',
      postContent: 'Test post',
      date: 'Today',
      numOfLikes: 2,
    );

    await tester.pumpWidget(MaterialApp(home: NewsfeedCard(post: post)));

    expect(find.text('2'), findsOneWidget);
    await tester.tap(find.text('2'));
    await tester.pump();
    expect(find.text('3'), findsOneWidget);

    await tester.tap(find.text('3'));
    await tester.pump();
    expect(find.text('2'), findsOneWidget);
  });

  testWidgets('notification opens the post it refers to', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: NotificationScreen()));

    await tester.tap(find.text('Lheea commented on a photo'));
    await tester.pumpAndSettle();

    expect(find.text('Lheea'), findsNWidgets(2));
    expect(find.text('3rd'), findsOneWidget);
  });
}
