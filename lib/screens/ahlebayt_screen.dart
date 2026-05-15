import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class AhleBaytScreen extends StatelessWidget {
  const AhleBaytScreen({super.key});

  final List<AhleBaytMember> members = const [
    AhleBaytMember(
      name: 'Prophet Muhammad',
      title: 'Last Messenger of Allah',
      subtitle: 'The Seal of Prophets',
      fullDescription: '''
FULL NAME: Muhammad ibn Abdullah

BIRTH: 12th Rabi-ul-Awwal, 571 CE, Mecca

TITLES:
- Rasul Allah (Messenger of Allah)
- Khatam an-Nabiyyin (Seal of Prophets)
- Al-Amin (The Trustworthy)
- Rahmatan lil Alameen (Mercy to Worlds)

MISSION:
Received first revelation at age 40. Preached Islam for 23 years. Transformed Arabian society. Established first Islamic state.

PROPHET'S LOVE FOR AHLE-BAYT:
"I leave behind two weighty things: Quran and my Ahl al-Bayt"
"Ali is from me, and I am from Ali"
"Fatima is a part of me"
"Hassan and Hussain are masters of youth of Paradise"

PASSING: 12th Rabi-ul-Awwal, 632 CE at age 63
BURIED: Masjid an-Nabawi, Medina
''',
    ),
    AhleBaytMember(
      name: 'Imam Ali',
      title: 'Commander of the Faithful',
      subtitle: 'First Male to Accept Islam',
      fullDescription: '''
FULL NAME: Ali ibn Abi Talib

BIRTH: 13th Rajab, 599 CE inside Holy Kaaba, Mecca

UNIQUE HONOR:
The only person ever born inside the Kaaba. First male to accept Islam at age 10. Prophet said: "I am the city of knowledge and Ali is its gate"

FAMILY:
Father: Abu Talib (Prophet's uncle)
Mother: Fatima bint Asad
Wife: Bibi Fatima Zahra
Sons: Imam Hassan, Imam Hussain
Daughters: Zainab, Umm Kulthum

BRAVERY:
Participated in all battles except Tabuk. Known as "Asadullah" (Lion of Allah). Returned the flag at Battle of Khaybar.

KNOWLEDGE:
4th Caliph of Islam (656-661 CE). Compiler of Quranic sciences. "Nahj al-Balagha" (Peak of Eloquence)

MARTYRDOM: 661 CE while praying in Kufa mosque
BURIED: Najaf, Iraq
''',
    ),
    AhleBaytMember(
      name: 'Bibi Fatima',
      title: 'Leader of the Women of Paradise',
      subtitle: 'Beloved Daughter of Prophet',
      fullDescription: '''
FULL NAME: Fatima bint Muhammad

BIRTH: 20th Jumada al-Thani, 605 CE, Mecca

TITLES:
Az-Zahra (The Radiant One)
Sayyidat Nisa al-Alamin (Leader of Women of Paradise)
Umm Abiha (Mother of her Father)

FAMILY:
Father: Prophet Muhammad
Mother: Khadijah bint Khuwaylid
Husband: Imam Ali
Children: Hassan, Hussain, Zainab, Umm Kulthum

PROPHET'S SAYINGS:
"Fatima is a part of me"
"Whoever hurts Fatima, hurts me"
"Fatima is the leader of all women of Paradise"

VIRTUES:
Most beloved daughter of Prophet. Chapter "Al-Kawthar" revealed about her. One of the 14 Infallibles.

MARTYRDOM: 95 days after Prophet's death
BURIED: Secret location in Medina
''',
    ),
    AhleBaytMember(
      name: 'Imam Hassan',
      title: 'The Grandson of Prophet',
      subtitle: 'Master of the Youth of Paradise',
      fullDescription: '''
FULL NAME: Al-Hasan ibn Ali

BIRTH: 15th Ramadan, 625 CE, Medina

TITLES:
Al-Mujtaba (The Chosen One)
Sayyid Shabab Ahl al-Jannah (Master of Youth of Paradise)

FAMILY:
Father: Imam Ali
Mother: Fatima Zahra
Grandfather: Prophet Muhammad

PROPHET'S LOVE:
"Hassan and Hussain are masters of youth of Paradise"
Prophet would carry them on his shoulders

CHARACTER:
Known for extreme generosity. Gave away all his wealth multiple times. Known for patience and forgiveness.

LEADERSHIP:
Became 5th Caliph for 6 months. Made peace with Muawiyah to save Muslim blood. Known as "The Peacemaker"

MARTYRDOM: 670 CE (poisoned)
BURIED: Jannat al-Baqi, Medina
''',
    ),
    AhleBaytMember(
      name: 'Imam Hussain',
      title: 'The Prince of Martyrs',
      subtitle: 'Symbol of Justice and Sacrifice',
      fullDescription: '''
FULL NAME: Al-Hussain ibn Ali

BIRTH: 3rd Shaban, 626 CE, Medina

TITLES:
Sayyid al-Shuhada (Master of Martyrs)
Al-Sibt (The Grandson)

FAMILY:
Father: Imam Ali
Mother: Fatima Zahra
Grandfather: Prophet Muhammad

PROPHET'S LOVE:
"Hussain is from me and I am from Hussain"
"Hussain is a lamp of guidance"

THE STAND AT KARBALA:
Refused to pledge allegiance to Yazid. Left Medina with 72 companions. Reached Karbala on 2nd Muharram, 680 CE.

BATTLE OF KARBALA (10th Muharram, 680 CE):
Surrounded by 30,000 enemy soldiers. No water for 3 days. All 72 companions were martyred. Infant son Ali Asghar was killed. Imam Hussain was martyred while prostrating.

LAST WORDS:
"If the religion of Muhammad cannot be preserved except by my death, then O swords, take me!"

LEGACY:
His sacrifice preserved true Islam. Every year millions mourn his martyrdom on Ashura. His message: "Never bow to tyranny"
BURIED: Karbala, Iraq
''',
    ),
    AhleBaytMember(
      name: 'Bibi Zainab',
      title: 'Heroine of Karbala',
      subtitle: 'Daughter of Imam Ali',
      fullDescription: '''
FULL NAME: Zainab bint Ali

BIRTH: 5th Jumada al-Awwal, 626 CE, Medina

TITLES:
Aqila bani Hashim (The Wise One of Bani Hashim)
Al-Aqila (The Learned)

FAMILY:
Father: Imam Ali
Mother: Fatima Zahra
Husband: Abdullah ibn Jafar
Brothers: Hassan, Hussain

ROLE IN KARBALA:
Witnessed the tragedy of Karbala. Cared for the orphan children after the battle. Gave powerful sermons in Kufa and Damascus. Challenged Yazid in his court.

HEROISM:
After her brother Hussain was martyred, she protected the women and children. She delivered a famous sermon in Yazid's court that exposed his tyranny.

LEGACY:
Symbol of patience, courage, and eloquence. Her sermons are studied for their powerful message. Known as the "Heroine of Karbala"

DEATH: 682 CE
BURIED: Damascus, Syria or Cairo, Egypt
''',
    ),
    AhleBaytMember(
      name: 'Imam Jafar Sadiq',
      title: 'The Truthful One',
      subtitle: 'Founder of Jafari School',
      fullDescription: '''
FULL NAME: Jafar ibn Muhammad

BIRTH: 17th Rabi-ul-Awwal, 702 CE, Medina

TITLES:
Al-Sadiq (The Truthful)
Imam al-Sadiq

FAMILY:
Father: Imam Muhammad al-Baqir
Mother: Umm Farwa
Son: Imam Musa al-Kadhim

KNOWLEDGE:
Founder of Jafari school of jurisprudence. Teacher of Abu Hanifa and Malik ibn Anas. Master of Islamic sciences, theology, and philosophy.

CONTRIBUTIONS:
Developed Islamic jurisprudence. Taught thousands of students. Wrote many books on various subjects. Spread knowledge at a time when learning was suppressed.

STUDENTS:
Abu Hanifa (founder of Hanafi school) said: "If not for the two years I spent with Jafar al-Sadiq, I would have been destroyed."

DEATH: 765 CE
BURIED: Jannat al-Baqi, Medina
''',
    ),
    AhleBaytMember(
      name: 'Imam Muhammad Baqir',
      title: 'The Exploder of Knowledge',
      subtitle: 'Great Scholar of Islam',
      fullDescription: '''
FULL NAME: Muhammad ibn Ali al-Baqir

BIRTH: 1st Rajab, 677 CE, Medina

TITLES:
Al-Baqir (The Exploder of Knowledge)
Imam al-Baqir

FAMILY:
Father: Imam Zayn al-Abidin
Mother: Fatima bint al-Hasan
Son: Imam Jafar al-Sadiq

KNOWLEDGE:
Known for his deep knowledge of Islamic sciences. He "split open" knowledge and explained it in detail. Students came from far away to learn from him.

CONTRIBUTIONS:
Expanded Islamic teachings. Wrote many books on jurisprudence and theology. Trained many scholars who later became leaders in their fields.

LEGACY:
He revived the teachings of Ahl al-Bayt. His students spread his knowledge throughout the Muslim world.

DEATH: 733 CE
BURIED: Jannat al-Baqi, Medina
''',
    ),
    AhleBaytMember(
      name: 'Imam Zayn Abidin',
      title: 'The Ornament of Worshippers',
      subtitle: 'Great Grandson of Prophet',
      fullDescription: '''
FULL NAME: Ali ibn Hussain Zayn al-Abidin

BIRTH: 15th Jumada al-Awwal, 659 CE, Medina

TITLES:
Al-Sajjad (The Prostrating One)
Zayn al-Abidin (Ornament of Worshippers)

FAMILY:
Father: Imam Hussain
Mother: Shahrbanu (daughter of Yazdegerd III)
Son: Imam Muhammad al-Baqir

CHARACTER:
Known for his constant worship and prayers. He would pray and prostrate for long hours. His face showed signs of prostration.

WRITINGS:
Sahifa al-Sajjadiyya (Psalms of Islam) - a collection of supplications. Risalat al-Huquq (Treatise on Rights) - explaining the rights of people.

AFTER KARBALA:
He survived the Battle of Karbala because he was ill. He and the women were taken as prisoners. He gave powerful sermons in Kufa and Damascus.

DEATH: 713 CE (poisoned)
BURIED: Jannat al-Baqi, Medina
''',
    ),
    AhleBaytMember(
      name: 'Imam Musa Kadhim',
      title: 'The Patient One',
      subtitle: 'Seventh Imam',
      fullDescription: '''
FULL NAME: Musa ibn Jafar al-Kadhim

BIRTH: 7th Safar, 745 CE, Medina

TITLES:
Al-Kadhim (The Patient One)
Al-Abd al-Salih (The Righteous Servant)

FAMILY:
Father: Imam Jafar al-Sadiq
Mother: Hamidah al-Barbariyyah
Son: Imam Ali al-Ridha

CHARACTER:
Known for his extreme patience and forgiveness. He would pray to Allah frequently. He was known as "The Righteous Servant" due to his devotion.

KNOWLEDGE:
Master of Islamic sciences. He continued the teaching tradition of his father. He trained many scholars.

IMPRISONMENT:
He was imprisoned many times by the Abbasid caliphs. He spent many years in prison because of his popularity. He remained patient throughout.

DEATH: 799 CE (poisoned in prison)
BURIED: Kazimain, Baghdad, Iraq
''',
    ),
    AhleBaytMember(
      name: 'Imam Ali Raza',
      title: 'The Pleasing One',
      subtitle: 'Eighth Imam',
      fullDescription: '''
FULL NAME: Ali ibn Musa al-Ridha

BIRTH: 11th Dhul Qa'dah, 765 CE, Medina

TITLES:
Al-Ridha (The Pleasing One)
Al-Imam al-Ridha

FAMILY:
Father: Imam Musa al-Kadhim
Mother: Umm al-Banin
Son: Imam Muhammad al-Jawad

KNOWLEDGE:
One of the most learned men of his time. Master of Islamic sciences, theology, and debates. He debated scholars of other religions and always won.

CROWN PRINCE:
The Abbasid caliph Mamun appointed him as his crown prince. This forced position allowed him to spread Islamic teachings widely.

DEBATES:
He held many public debates with scholars of different religions. His debates are recorded in books. He always emerged victorious.

DEATH: 818 CE (poisoned)
BURIED: Mashhad, Iran (one of the largest shrines in the world)
''',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/auth.jpg'),
            fit: BoxFit.cover,
            opacity: 0.15,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              AppBar(
                title: const Text(
                  'Ahle-Bayt',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                centerTitle: true,
                backgroundColor: Colors.transparent,
                elevation: 0,
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: members.length,
                  itemBuilder: (context, index) {
                    final member = members[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withAlpha(30),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Material(
                          color: AppColors.cardBg.withAlpha(230),
                          child: InkWell(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => AhleBaytDetailScreen(member: member),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [AppColors.gold.withAlpha(30), AppColors.gold.withAlpha(10)],
                                      ),
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Icon(Icons.people, color: AppColors.gold, size: 28),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          member.name,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 18,
                                            color: AppColors.textDark,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          member.title,
                                          style: TextStyle(
                                            fontSize: 13,
                                            color: AppColors.gold,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          member.subtitle,
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Colors.white54,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.gold),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AhleBaytMember {
  final String name;
  final String title;
  final String subtitle;
  final String fullDescription;

  const AhleBaytMember({
    required this.name,
    required this.title,
    required this.subtitle,
    required this.fullDescription,
  });
}

class AhleBaytDetailScreen extends StatelessWidget {
  final AhleBaytMember member;
  const AhleBaytDetailScreen({required this.member});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/auth.jpg'),
            fit: BoxFit.cover,
            opacity: 0.15,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              AppBar(
                title: Text(
                  member.name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                centerTitle: true,
                backgroundColor: Colors.transparent,
                elevation: 0,
                leading: IconButton(
                  icon: Icon(Icons.arrow_back_ios, color: AppColors.gold),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white.withAlpha(30),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: AppColors.gold.withAlpha(40), width: 1),
                    ),
                    child: Text(
                      member.fullDescription,
                      style: TextStyle(
                        fontSize: 16,
                        height: 1.6,
                        color: AppColors.textDark,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}