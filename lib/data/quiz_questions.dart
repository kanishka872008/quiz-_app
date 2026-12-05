import '../models/question.dart';

/// Default set of 10 quiz questions covering general knowledge, science, and technology.
const List<Question> quizQuestions = [
  Question(
    questionText: 'Which planet in our solar system is known as the Red Planet?',
    options: ['Venus', 'Mars', 'Jupiter', 'Saturn'],
    correctAnswer: 'Mars',
  ),
  Question(
    questionText: 'What programming language is used to build Flutter apps?',
    options: ['Kotlin', 'Swift', 'Dart', 'TypeScript'],
    correctAnswer: 'Dart',
  ),
  Question(
    questionText: 'What is the largest ocean on Earth?',
    options: [
      'Atlantic Ocean',
      'Indian Ocean',
      'Arctic Ocean',
      'Pacific Ocean',
    ],
    correctAnswer: 'Pacific Ocean',
  ),
  Question(
    questionText: 'Which chemical element has the symbol "O"?',
    options: ['Gold', 'Oxygen', 'Osmium', 'Oganesson'],
    correctAnswer: 'Oxygen',
  ),
  Question(
    questionText: 'Who painted the Mona Lisa?',
    options: [
      'Vincent van Gogh',
      'Pablo Picasso',
      'Leonardo da Vinci',
      'Michelangelo',
    ],
    correctAnswer: 'Leonardo da Vinci',
  ),
  Question(
    questionText: 'In computing, what does "HTTP" stand for?',
    options: [
      'HyperText Transfer Protocol',
      'High Transmission Text Program',
      'Hyperlink Tracking Terminal Process',
      'Host Transfer Text Protocol',
    ],
    correctAnswer: 'HyperText Transfer Protocol',
  ),
  Question(
    questionText: 'How many continents are there on Earth?',
    options: ['5', '6', '7', '8'],
    correctAnswer: '7',
  ),
  Question(
    questionText: 'Which gas do plants primarily absorb for photosynthesis?',
    options: ['Nitrogen', 'Carbon Dioxide', 'Hydrogen', 'Helium'],
    correctAnswer: 'Carbon Dioxide',
  ),
  Question(
    questionText: 'What is the capital city of Japan?',
    options: ['Osaka', 'Kyoto', 'Tokyo', 'Yokohama'],
    correctAnswer: 'Tokyo',
  ),
  Question(
    questionText: 'Which data structure operates on a Last-In, First-Out (LIFO) principle?',
    options: ['Queue', 'Stack', 'Linked List', 'Binary Tree'],
    correctAnswer: 'Stack',
  ),
];
