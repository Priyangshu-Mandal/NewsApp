import 'package:intl/intl.dart';

final List<Article> articles = <Article>[
  Article(
    title: 'Hell and High Water: the Year in Climate Chaos',
    source: (id: null, name: 'CounterPunch'),
    desc: '2024 will be the warmest year on record...',
    author: 'Jeffrey St. Clair',
    content: '''2024 will be the warmest year on record, the year warming topped 1.5 degrees Celsius. It’s the year the US set new oil and gas production records, surpassing Saudi Arabia and Russia. It’s a year that saw the US re-elect a climate denier who vows to double US oil production over these record levels, assuming that’s even possible.  

It’s a year that saw two of the most destructive hurricanes in US history roar back across the Gulf Coast. It’s the year a tropical cyclone demolished the French colony of Mayotte, killing as many as 10,000 people. In 2024, the temperature in Death Valley hit 130.1; Tepache, Mexico, 125.6; Aswan, Egypt, 121; Las Vegas, 120; and Redding, California, 118. Van Buren, Missouri topped 90 in February. It was the year arid regions like Valencia, Spain, the UAE, Morocco and Algeria, Roswell, New Mexico, and Moab, Utah experienced devastating floods. Storm Boris unleashed a month’s worth of rain in 24 hours on much of Europe. Meanwhile, much of the mid-Atlantic region in the US went more than a month without rain this fall. 

It’s the year the UN climate conference, held in the oil city of Baku, failed to reach an agreement on phasing out fossil fuels and committed to providing less than a third of the annual climate funding needed for developing nations to transition from fossil fuels. It’s the year when CO2 levels hit 425.01 PPM, nearly 3 PPM more than last year’s record high. It’s the year when wildfires in Canada burned all year long.''',
    date: '2024-12-20T06:59:11Z',
    imageURL: 'lib/images/flaglongview-scaled.jpeg',
  ),

  Article(
      title: 'A 3D Camera for the Brain: The Simplified Science of MRI',
      source: (id: null, name: 'Neuwritesd.org'),
      desc: 'Have you ever dreamed of having Superman’s power of “X-Ray Vision,” or the ability to see through solid objects? While it is uncertain if this superpower was their motivation, medical researchers and physical scientists in the 1970s were able to turn this dre…',
      author: 'Vani Taluja',
      content: '''Have you ever dreamed of having Superman’s power of “X-Ray Vision,” or the ability to see through solid objects? While it is uncertain if this superpower was their motivation, medical researchers and physical scientists in the 1970s were able to turn this dream into a sort of reality with the invention of the MRI scan [1].

MRI is a non-invasive method used by physicians and scientists to gain insight into the structure and function of internal organs, often to help determine the root of unexplained symptoms like chronic headaches or seizures. This procedure can sound pretty scary if you’ve never had one before, and it is common to have questions about not only how safe of a procedure it is, but what exactly is happening in the body during an MRI. Let’s talk about it!''',
      date: '2024-12-20T04:52:29Z',
      imageURL: 'lib/images/mris.jpg'
  )
];



class Article{
  final ({int? id, String name}) source;
  final String author, title, desc, content;
  final String imageURL;
  final String date;
  DateTime? dateTime;

  Article({required this.source, required this.author, required this.title, required this.desc, required this.content, required this.imageURL, required this.date}){
    dateTime = DateTime.parse(date);
  }

  String getDate(){
    return DateFormat('dd MMM yyyy').format(dateTime!);
  }
}