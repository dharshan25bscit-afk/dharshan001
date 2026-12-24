import 'package:flutter/material.dart';

class TopicExample {
  final String title;
  final String scenario;
  final String warningSigns;
  final String lawfulStep;

  const TopicExample({
    required this.title,
    required this.scenario,
    required this.warningSigns,
    required this.lawfulStep,
  });
}

class CyberTopic {
  final String id;
  final String title;
  final String category;
  final String shortSummary;
  final String explanation;
  final String readTime;
  final IconData icon;
  final List<String> keyPoints;
  final List<String> lawfulNextSteps;
  final List<String> avoidList;
  final String legalNote;
  final List<TopicExample> examples;

  const CyberTopic({
    required this.id,
    required this.title,
    required this.category,
    required this.shortSummary,
    required this.explanation,
    required this.readTime,
    required this.icon,
    required this.keyPoints,
    required this.lawfulNextSteps,
    required this.avoidList,
    required this.legalNote,
    required this.examples,
  });
}

class QuizQuestion {
  final String id;
  final String topicId;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;

  const QuizQuestion({
    required this.id,
    required this.topicId,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });
}

class ReferenceItem {
  final String id;
  final String term;
  final String category;
  final String definition;
  final String actionTip;

  const ReferenceItem({
    required this.id,
    required this.term,
    required this.category,
    required this.definition,
    required this.actionTip,
  });
}

class HelplineContact {
  final String title;
  final String value;
  final String description;
  final IconData icon;

  const HelplineContact({
    required this.title,
    required this.value,
    required this.description,
    required this.icon,
  });
}

class ChecklistItem {
  final String id;
  final String title;
  final String subtitle;

  const ChecklistItem({
    required this.id,
    required this.title,
    required this.subtitle,
  });
}
