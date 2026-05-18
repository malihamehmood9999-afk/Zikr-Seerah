import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/app_colors.dart';

class SeerahDetailScreen extends StatefulWidget {
  final String storyId;
  const SeerahDetailScreen({super.key, required this.storyId});

  @override
  State<SeerahDetailScreen> createState() => _SeerahDetailScreenState();
}

class _SeerahDetailScreenState extends State<SeerahDetailScreen> {
  bool _isBookmarked = false;

  @override
  void initState() {
    super.initState();
    _loadBookmark();
  }

  Future<void> _loadBookmark() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _isBookmarked = prefs.getBool('bookmark_${widget.storyId}') ?? false;
    });
  }

  Future<void> _toggleBookmark() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _isBookmarked = !_isBookmarked;
      prefs.setBool('bookmark_${widget.storyId}', _isBookmarked);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isBookmarked ? '✨ Added to bookmarks' : 'Removed from bookmarks'),
        backgroundColor: AppColors.gold,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _shareStory() {
    Share.share('📖 ${_getStoryTitle()}\n\n${_getDetailedStory()}\n\n📱 Shared from Zikr & Seerah App');
  }

  String _getStoryTitle() {
    switch (widget.storyId) {
      case 'year_of_elephant': return '🐘 The Year of Elephant';
      case 'birth': return '✨ Birth of Prophet Muhammad ﷺ';
      case 'childhood': return '👶 Childhood of the Prophet';
      case 'marriage': return '💚 Marriage to Khadijah (RA)';
      case 'revelation': return '📖 The First Revelation';
      case 'open_preaching': return '📢 Open Preaching in Mecca';
      case 'hijrah': return '🕋 The Hijrah - Migration to Medina';
      case 'battle_of_badr': return '⚔️ Battle of Badr';
      case 'conquest_of_mecca': return '🕋 Conquest of Mecca';
      case 'farewell_sermon': return '📜 Farewell Sermon';
      default: return 'Seerah Story';
    }
  }

  String _getDetailedStory() {
    switch (widget.storyId) {
    // ==================== STORY 1: YEAR OF ELEPHANT ====================
      case 'year_of_elephant':
        return '''🐘 THE YEAR OF ELEPHANT (AAM-UL-FIL) 🐘

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📅 DATE: 570 CE
📍 PLACE: Mecca, Arabia

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🌟 BACKGROUND:

Abraha, the Christian ruler of Yemen, was jealous of the Kaaba. He built a grand cathedral called "Al-Qullays" in Yemen to divert pilgrims from Mecca.

When the Arabs did not respond, he became furious and decided to destroy the Kaaba. He gathered a large army including powerful elephants - something the Arabs had never seen before.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🐘 THE MARCH:

Abraha's army marched towards Mecca with several elephants. The lead elephant was named "Mahmud" - the biggest and strongest.

When they reached near Mecca, something miraculous happened...

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

✨ THE MIRACLE:

• The lead elephant (Mahmud) REFUSED to move towards the Kaaba
• It would kneel down when directed towards Mecca
• No matter how much they beat it, the elephant wouldn't budge
• When turned away from Mecca, the elephant would run quickly

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🕊️ DIVINE PUNISHMENT:

• Allah sent flocks of birds (Ababil) carrying stones of baked clay (Sijjil)
• Each bird carried 3 stones - one in beak, two in claws
• The birds dropped the stones on Abraha's army
• Every soldier hit by a stone was instantly destroyed
• The army was completely annihilated

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📖 MENTIONED IN QURAN:

Surah Al-Fil (Chapter 105):

"Have you not considered how your Lord dealt with the companions of the elephant? Did He not make their plan into misguidance? And He sent against them birds in flocks, striking them with stones of baked clay, making them like eaten straw."

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

💚 SIGNIFICANCE:

• The Kaaba was protected by Allah Himself
• Abraha retreated in disgrace and later died
• This event became known as the "Year of the Elephant"
• The Prophet Muhammad ﷺ was born in this same year
• This was a sign that the last prophet would come from Arabia

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📌 LESSON:

No power on earth can harm the House of Allah. Allah protects His sanctuary and His religion.

"The plot of evil only affects its own people." (Quran 35:43)''';

    // ==================== STORY 2: BIRTH OF PROPHET ====================
      case 'birth':
        return '''✨ THE BLESSED BIRTH OF PROPHET MUHAMMAD ﷺ ✨

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📅 DATE: 12th Rabi-ul-Awwal, 571 CE
📍 PLACE: Mecca, Arabia

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🌟 MIRACULOUS EVENTS AT BIRTH:

• A brilliant light emanated from his mother's womb that lit up the palaces of Syria
• The Persian palace of Kisra shook and its 14 balconies collapsed
• The sacred fire of Persia (burning for over 1,000 years) was extinguished
• The ancient churches on Lake Sawa collapsed
• Idols all over Arabia fell face down

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

👨‍👩‍👦 FAMILY BACKGROUND:

• Father: Abdullah ibn Abd al-Muttalib (passed away 2 months before birth)
• Mother: Amina bint Wahb
• Grandfather: Abd al-Muttalib (named him "Muhammad")
• Great-grandfather: Hashim

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🌟 THE NAME "MUHAMMAD":

His grandfather Abd al-Muttalib named him "Muhammad" which means "The Praised One". When asked why he chose this name, he said: "I want him to be praised by Allah in the heavens and by people on earth."

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🌙 PROPHECIES BEFORE HIS BIRTH:

• The Jewish rabbis had foretold the coming of a prophet in Arabia
• Monks in Syria knew about the final prophet
• The scriptures of previous nations mentioned him

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

💚 SIGNIFICANCE:

The Prophet ﷺ was sent as "Rahmatan lil Alameen" - Mercy to all Mankind. His birth marked the beginning of the end of the age of ignorance (Jahiliyyah).

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🤲 DUA:

"O Allah, send blessings upon Muhammad and upon the family of Muhammad, as You sent blessings upon Ibrahim and upon the family of Ibrahim. Indeed, You are Praiseworthy and Glorious."

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

May Allah send countless blessings upon him! 🤲''';

    // ==================== STORY 3: CHILDHOOD ====================
      case 'childhood':
        return '''👶 CHILDHOOD OF PROPHET MUHAMMAD ﷺ 👶

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📅 EARLY YEARS: 575-595 CE

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🌙 NURSING IN THE DESERT:

• According to Arab tradition, newborns were sent to the desert for nursing
• Prophet was nursed by Halima Sa'diyah from the Banu Sa'd tribe
• He spent 4-5 years in the desert
• This strengthened his body and purified his speech
• The desert air made him strong and healthy

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

✨ THE INCIDENT OF THE CHEST CLEANING (SHAQQ AL-SADR):

When the Prophet was young, two angels (Jibreel and Mika'il) came to him. They opened his chest, removed a black clot (which was the part of Satan), washed it with Zamzam water, and filled it with faith and wisdom.

This event purified him from all evil and prepared him for prophethood.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

💔 LOSSES IN CHILDHOOD:

• Father Abdullah: Died before his birth (in Madinah)
• Mother Amina: Died when he was 6 years old (in Abwa, while returning from Madinah)
• Grandfather Abd al-Muttalib: Died when he was 8 years old

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

👨 CARE OF UNCLE ABU TALIB:

After his grandfather's death, his uncle Abu Talib took care of him. Abu Talib was kind and protective, though he never accepted Islam.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🌟 HIS CHARACTER AS A YOUNG MAN:

• Known for his truthfulness and honesty
• Never lied or deceived anyone
• Never worshipped idols
• Known as "Al-Amin" (The Trustworthy)
• Known as "As-Sadiq" (The Truthful)
• Stayed away from all evil practices

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📌 EARLY INCIDENTS:

• As a young boy, he tended sheep around Mecca
• He accompanied his uncle on trade trips to Syria
• He was known for his wisdom even as a youth
• He participated in "Hilf al-Fudul" (an alliance to help the oppressed)

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

💚 LESSON:

Despite losing his parents and grandfather at a young age, Allah protected him and prepared him for the greatest mission in human history.''';

    // ==================== STORY 4: MARRIAGE TO KHADIJAHA ====================
      case 'marriage':
        return '''💚 MARRIAGE TO KHADIJA BINT KHUWAYLID (RA) 💚

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📅 DATE: 595 CE
📍 PLACE: Mecca

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

👑 WHO WAS KHADIJA (RA):

• She was a noble, wealthy businesswoman
• Known for her purity and good character
• Called "Tahira" (The Pure One)
• Never worshipped idols
• Was 40 years old at the time of marriage

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🌟 HOW THEY MET:

• Khadijah needed a trustworthy man to trade her goods in Syria
• She heard about Muhammad's (ﷺ) honesty and chose him
• He was 25 years old at that time
• He took her goods to Syria with her slave Maysarah

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

✨ MIRACULOUS EVENTS:

• Maysarah saw two angels shading the Prophet from the sun
• The Prophet's honesty brought double profit
• Clouds would shade him while he travelled
• A monk in Syria recognized him as the future prophet

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

💍 THE PROPOSAL:

Khadijah was so impressed by his character that she proposed marriage through her friend Nafisa. The Prophet accepted, and his uncle Abu Talib gave the marriage sermon.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

👨‍👩‍👧 CHILDREN:

• Qasim (died in infancy)
• Zainab (RA)
• Ruqayyah (RA)
• Umm Kulthum (RA)
• Fatima Zahra (RA)
• Abdullah (also known as Tayyib and Tahir)

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

💚 KHADIJA'S SUPPORT:

• First person to accept Islam
• Supported the Prophet emotionally and financially
• Stood by him during the 3-year boycott
• Comforted him after the first revelation
• The Prophet remained monogamous until her death

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

💔 HER DEATH:

Khadijah (RA) died in 619 CE, known as the "Year of Sorrow" along with Abu Talib's death. The Prophet was deeply saddened.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

💚 PROPHET'S LOVE FOR HER:

Years after her death, the Prophet would send gifts to her friends and say: "She believed in me when no one else did. She accepted Islam when people rejected me."

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📌 LESSON:

A righteous spouse is a great blessing from Allah. Khadijah (RA) is the greatest example of a supportive and loving wife.''';

    // ==================== STORY 5: FIRST REVELATION ====================
      case 'revelation':
        return '''📖 THE FIRST REVELATION 📖

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📅 DATE: 610 CE
📍 PLACE: Cave Hira, Mount Noor, Mecca
👤 AGE: 40 years old

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🏔️ CAVE HIRA:

• A small cave on Jabal al-Noor (Mountain of Light)
• About 4 meters long and 1.75 meters wide
• Located about 2 hours climb from Mecca
• The Prophet used to retreat here for days to meditate

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🌙 BEFORE THE REVELATION:

• The Prophet saw true dreams that came true
• He would spend time in the cave worshipping one God
• He was troubled by the idol worship and ignorance in society
• He was searching for the truth

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

👼 THE ENCOUNTER WITH ANGEL JIBREEL:

One night, while meditating, Angel Jibreel (Gabriel) suddenly appeared to the Prophet.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📜 THE CONVERSATION:

• Jibreel: "Iqra!" (Read!)
• Prophet: "Ma ana bi qari" (I am not a reader)
• Jibreel squeezed him tightly, then released: "Iqra!"
• Prophet: "Ma ana bi qari"
• Jibreel squeezed him again: "Iqra!"
• Prophet: "Ma ana bi qari"
• Jibreel squeezed him a third time and revealed the first verses

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📖 THE FIRST REVELATION (Surah Al-Alaq 96:1-5):

بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ

"اقْرَأْ بِاسْمِ رَبِّكَ الَّذِي خَلَقَ
خَلَقَ الْإِنْسَانَ مِنْ عَلَقٍ
اقْرَأْ وَرَبُّكَ الْأَكْرَمُ
الَّذِي عَلَّمَ بِالْقَلَمِ
عَلَّمَ الْإِنْسَانَ مَا لَمْ يَعْلَمْ"

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🔤 TRANSLATION:

"Read! In the Name of your Lord Who has created.
He has created man from a clot.
Read! And your Lord is the Most Generous.
Who has taught by the pen.
He has taught man that which he knew not."

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

💚 AFTERMATH:

• The Prophet rushed home trembling
• He called out: "Cover me! Cover me!"
• Khadijah (RA) covered him with a blanket
• He told her everything, fearing for himself
• Khadijah comforted him and took him to Waraqa ibn Nawfal

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

👴 WARAQA IBN NAWFAL:

• Khadijah's cousin, a Christian scholar
• He had studied previous scriptures
• He knew Hebrew and had translated parts of the Bible
• Upon hearing the revelation, he confirmed:
  "This is the same Angel (Namous) that Allah sent to Moses (Musa)."

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

💚 SIGNIFICANCE:

This momentous event marked:
• The beginning of 23 years of revelation
• The start of Prophet's ﷺ mission
• The birth of Islam as we know it
• The first step in transforming humanity

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📌 LESSON:

Allah chooses whom He wills for His message. The Prophet was chosen because of his truthfulness and pure heart.''';

    // ==================== STORY 6: OPEN PREACHING ====================
      case 'open_preaching':
        return '''📢 OPEN PREACHING IN MECCA 📢

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📅 YEAR: 613 CE (3 years after first revelation)

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🌙 THE COMMAND:

For the first three years, the Prophet (ﷺ) preached secretly. Then Allah commanded him to preach openly:

"Therefore proclaim openly what you are commanded, and turn away from the polytheists." (Quran 15:94)

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🏔️ THE CALL ON MOUNT SAFA:

The Prophet climbed Mount Safa and called out to all the Quraysh tribes:

"O people of Quraysh! If I told you an army is behind this hill, would you believe me?"

They said: "Yes, you have never lied to us."

He said: "Then I warn you of a severe punishment from Allah. I am a warner to you before a great torment."

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

😤 THE REJECTION:

• Abu Lahab (Prophet's uncle) rejected harshly
• He said: "May you perish! Is this why you gathered us?"
• Surah Al-Masad was revealed condemning him and his wife
• Most Quraysh leaders mocked and ridiculed the Prophet

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

😔 PERSECUTION OF MUSLIMS:

The Quraysh began to persecute the weak Muslims:

• Bilal (RA) was dragged through streets and tortured
• He kept saying "Ahad, Ahad" (One God)
• Sumayyah (RA) became the FIRST martyr of Islam
• Her husband Yasir (RA) was also martyred
• Ammar (RA) was severely tortured
• The Prophet himself was mocked and abused
• They threw camel intestines on him while praying

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🛡️ THE BOYCOTT:

• The Quraysh imposed a 3-year boycott on Banu Hashim
• Muslims were confined to a valley (Shi'b Abi Talib)
• No food or trade was allowed
• Only Khadijah's wealth and Abu Talib's protection saved them

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

😭 THE YEAR OF SORROW (619 CE):

Two tragic events happened this year:
• Abu Talib (Prophet's protector) died
• Khadijah (RA) (Prophet's supporter) died
• This year is called "Aam al-Huzn" (Year of Sorrow)

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📌 LESSON:

Despite severe persecution, the Prophet and his companions never gave up. They remained patient and steadfast for the sake of Allah.

"The victory of Allah is near." (Quran 2:214)''';

    // ==================== STORY 7: HIJRAH ====================
      case 'hijrah':
        return '''🕋 THE HIJRAH - MIGRATION TO MEDINA 🕋

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📅 YEAR: 622 CE (13 years after first revelation)

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

⚠️ WHY HIJRAH?

• Muslims were tortured for 13 years in Mecca
• The Quraysh had intensified their persecution
• The Prophet had lost his protector (Abu Talib)
• The Quraysh planned to assassinate the Prophet

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🗡️ THE ASSASSINATION PLOT:

• 11 young men from each Quraysh tribe planned to kill the Prophet
• They would strike simultaneously so blame couldn't fall on one tribe
• Allah revealed the plot to the Prophet
• The Prophet asked Ali (RA) to sleep in his bed

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🏃‍♂️ THE JOURNEY BEGINS:

• Prophet and Abu Bakr (RA) left Mecca at night
• They headed towards the Cave of Thawr
• Ali (RA) slept in Prophet's bed to fool the assassins
• The assassins surrounded the house but found Ali

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🕋 CAVE OF THAWR (3 DAYS):

• They hid in the cave for 3 days
• A spider miraculously spun a web at the entrance
• Pigeons built a nest and laid eggs
• When pursuers came, they saw this and left, thinking no one entered
• Abu Bakr's son Abdullah brought them news
• Amir bin Fuhayrah (shepherd) brought them milk

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🏃 THE PURSUIT:

• Quraysh offered 100 camels reward for capture
• Suraqah bin Malik saw them and pursued
• His horse sank into sand three times
• He asked for mercy, Prophet forgave him
• Suraqah returned and misled other pursuers

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🏡 ARRIVAL IN QUBA:

• Reached Quba (near Medina) on 12th Rabi-ul-Awwal
• Built Masjid Quba - the first mosque in Islam
• Stayed there for 4 days
• Ali (RA) joined them after returning the stolen goods

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🎉 ENTRY INTO MEDINA:

• People lined the streets, singing "Tala'al-Badru Alayna"
• Every family wanted the Prophet to stay with them
• Prophet let his camel Qaswa kneel wherever Allah willed
• It knelt at the home of Abu Ayyub al-Ansari

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🤝 BROTHERHOOD:

• Prophet established brotherhood between Muhajireen (migrants) and Ansar (helpers)
• Each Ansari shared his home and wealth with a Muhajir
• The Ansar said: "Take half of our wealth"
• The Muhajireen were grateful and worked hard

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📜 CONSTITUTION OF MEDINA:

• First written constitution in history
• Established freedom of religion
• Created a defense pact
• Jews and Christians had rights

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📅 SIGNIFICANCE:

• Marks beginning of Islamic Calendar (Hijri Calendar - 1 AH)
• First Islamic state was established
• Muslims could practice freely
• Islam began to spread rapidly

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

💚 LESSON:

"With hardship comes ease." The Hijrah teaches us that when you leave something for Allah, Allah gives you something better. The Prophet left his beloved Mecca and received Medina - where Islam flourished.''';

    // ==================== STORY 8: BATTLE OF BADR ====================
      case 'battle_of_badr':
        return '''⚔️ BATTLE OF BADR - THE FIRST MAJOR BATTLE ⚔️

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📅 YEAR: 624 CE (2 AH)
📍 PLACE: Badr, near Medina
📆 DATE: 17th Ramadan

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

⚔️ THE ARMIES:

| Muslims | Quraysh |
|---------|---------|
| 313 men | 1,000 men |
| 2 horses | 100 horses |
| 70 camels | 170 camels |
| Poorly equipped | Well equipped |

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🌟 WHY THE BATTLE:

• The Quraysh had seized Muslim property in Mecca
• They had tortured Muslims for years
• They were marching to attack Medina
• A caravan was passing nearby

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🕌 THE NIGHT BEFORE:

• The Prophet prayed all night: "O Allah, if this small group is destroyed, there will be no one to worship You"
• Allah promised victory
• The Muslims were given firm faith

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

✨ DIVINE HELP:

• Rain fell on Muslim camp but not on Quraysh
• Muslims were refreshed, Quraysh stuck in mud
• Angels came to assist the Muslims
• 5,000 angels led by Jibreel (AS) fought alongside

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

💪 THE BATTLE:

• The Prophet threw pebbles towards the enemy saying "Be defeated"
• The Muslims fought with incredible courage
• Hamza (RA), Ali (RA), and Abu Bakr (RA) fought bravely
• The enemy was terrified by the sight of angels

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

✨ VICTORY:

• 70 Quraysh were killed
• 70 were captured
• Abu Jahl (chief enemy of Islam) was killed
• 14 Muslims were martyred

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

💚 TREATMENT OF PRISONERS:

• The Prophet ordered kind treatment
• Prisoners who could read/write taught Muslims as ransom
• Poor prisoners were freed without ransom

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📖 MENTIONED IN QURAN:

Surah Al-Anfal (The Spoils of War) was revealed about this battle:

"And Allah helped you at Badr when you were weak. So fear Allah that you may be grateful." (Quran 3:123)

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

💚 SIGNIFICANCE:

• This battle established Islam as a major power
• It's called "Yawm al-Furqan" (The Day of Criterion)
• It proved that faith can overcome numbers
• The Quraysh never recovered from this loss

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📌 LESSON:

Victory comes from Allah, not from numbers or equipment. The 313 Muslims defeated 1,000 well-equipped soldiers because of their faith and Allah's help.''';

    // ==================== STORY 9: CONQUEST OF MECCA ====================
      case 'conquest_of_mecca':
        return '''🕋 CONQUEST OF MECCA - VICTORY WITHOUT BLOODSHED 🕋

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📅 YEAR: 630 CE (8 AH)
📍 PLACE: Mecca
👥 FORCE: 10,000 Muslims

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🌟 BACKGROUND:

• The Quraysh broke the peace treaty of Hudaybiyyah
• They attacked an ally of the Muslims
• The Prophet decided to march to Mecca
• He kept the plan secret to avoid bloodshed

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🏃‍♂️ THE MARCH:

• 10,000 Muslims marched towards Mecca
• They lit 10,000 fires to show their strength
• Abu Sufyan (Quraysh leader) came to spy
• He was captured and shown the Muslim army

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🤝 ABU SUFYAN'S ACCEPTANCE OF ISLAM:

• Abbas (RA) recognized Abu Sufyan and brought him to the Prophet
• The Prophet offered him safety if he accepted Islam
• Abu Sufyan accepted Islam
• The Prophet declared: "Whoever enters Abu Sufyan's house is safe"

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🕌 THE ENTRY INTO MECCA:

• The Prophet entered Mecca humbly on his camel
• His head was bowed in gratitude to Allah
• He was reciting Surah Al-Fath (Victory)
• The Muslims entered in two columns

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🤲 THE ULTIMATE FORGIVENESS:

The Prophet gathered the Quraysh and asked:
"What do you think I will do to you?"

They said: "You are a noble brother, son of a noble brother."

The Prophet replied: "Go, you are free." (La tathriba alaykum)

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

💚 NO REVENGE WAS TAKEN!

• This is the greatest act of forgiveness in history
• His persecutors were forgiven
• Those who killed his uncle Hamza were forgiven
• Those who tortured Muslims for 21 years were forgiven

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🕋 CLEANSING THE KAABA:

• The Prophet went to the Kaaba
• There were 360 idols inside and around it
• He pointed at each idol and it fell down
• He recited: "Truth has come and falsehood has vanished"
• The Kaaba was purified for the worship of One God

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🕌 THE FIRST PRAYER:

• The Prophet ordered Bilal (RA) to give the Adhan (call to prayer)
• The Adhan was heard in Mecca for the first time
• The Prophet led the prayer inside the Kaaba
• The Quraysh watched in amazement

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

💚 THE PEOPLE ACCEPT ISLAM:

• Thousands accepted Islam that day
• Even the enemies became Muslims
• Hind (who had eaten Hamza's liver) accepted Islam
• Wahshi (who killed Hamza) accepted Islam

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📌 LESSON:

"Forgiveness is the sunnah of the Prophet." The conquest of Mecca teaches us that Islam is a religion of mercy, forgiveness, and peace.

"And the servants of the Most Merciful are those who walk upon the earth in humility." (Quran 25:63)''';

    // ==================== STORY 10: FAREWELL SERMON ====================
      case 'farewell_sermon':
        return '''📜 THE FAREWELL SERMON (KHUTBAT AL-WADA) 📜

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📅 DATE: 9th Dhul Hijjah, 632 CE (10 AH)
📍 PLACE: Mount Arafat
👥 AUDIENCE: Over 100,000 companions

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🕋 BACKGROUND:

• The Prophet performed his first and only Hajj
• It was the 10th year after the Hijrah
• He knew it was his final Hajj
• He delivered a sermon that would be remembered forever

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📜 THE SERMON TEXT:

"O People! Listen to my words carefully. I do not know whether I will ever meet you here again after this year."

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📖 KEY POINTS:

1. SANCTITY OF LIFE AND PROPERTY:
   "Your lives and your properties are sacred to one another until the Day of Judgment."

2. ABOLITION OF USURY (INTEREST):
   "All usury is abolished. Your capital is yours, neither inflict nor suffer inequality."

3. ABOLITION OF BLOOD FEUDS:
   "All blood feuds from pre-Islamic times are abolished."

4. RIGHTS OF WOMEN:
   "Treat women with kindness and respect. They are your partners."

5. EQUALITY OF ALL HUMANS:
   "All humans are equal. No Arab is superior to a non-Arab. No white is superior to a black. Superiority is only through piety."

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

6. HOLD FAST TO QURAN AND SUNNAH:
   "I leave behind two things. If you hold onto them, you will never go astray: the Book of Allah and my Sunnah (example)."

7. NO PROPHET AFTER ME:
   "No prophet will come after me. No new religion will come."

8. WORSHIP OF ONE GOD:
   "Worship Allah, pray five times, fast Ramadan, give Zakat, perform Hajj."

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

💚 FINAL REVELATION:

After the sermon, this verse was revealed:

"This day I have perfected your religion for you, completed My favor upon you, and have chosen for you Islam as your religion." (Surah Al-Maidah: 3)

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🤲 THE PROPHET'S QUESTION:

The Prophet asked the crowd: 
"Have I conveyed the message?"

100,000 voices shouted: "YES!"

The Prophet raised his finger to the sky and said:
"O Allah, bear witness!"

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

💔 THE FINAL DAYS:

• The Prophet returned to Medina after Hajj
• He spent 81 days more
• He became ill and passed away
• He passed away on 12th Rabi-ul-Awwal, 11 AH
• He was 63 years old

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

💚 HIS FINAL WORDS:

"The prayer! The prayer! And fear Allah regarding those whom your right hands possess (servants)."

"O Allah, forgive me and have mercy on me. Join me with the highest company (in Paradise)."

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📌 LESSON:

The Farewell Sermon is a complete guide to life. It teaches us about justice, equality, women's rights, and following the Quran and Sunnah.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🤲 DUA:

O Allah, send blessings upon Muhammad and upon the family of Muhammad.

May we be blessed to meet the Prophet in Jannah. Ameen.

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

💚💚💚💚💚💚💚💚💚💚💚💚💚💚💚💚💚💚''';

      default: return 'Story content will be added soon...';
    }
  }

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
              // Custom App Bar with Actions
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: Icon(Icons.arrow_back_ios, color: AppColors.gold, size: 22),
                    ),
                    Expanded(
                      child: Text(
                        _getStoryTitle(),
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark,
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    // Bookmark Button
                    IconButton(
                      onPressed: _toggleBookmark,
                      icon: Icon(
                        _isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                        color: AppColors.gold,
                        size: 24,
                      ),
                    ),
                    // Share Button
                    IconButton(
                      onPressed: _shareStory,
                      icon: Icon(Icons.share, color: AppColors.gold, size: 22),
                    ),
                  ],
                ),
              ),
              // Story Content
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
                    child: Column(
                      children: [
                        Text(
                          _getDetailedStory(),
                          style: TextStyle(
                            fontSize: 16,
                            height: 1.8,
                            color: AppColors.textDark,
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Share Button at bottom
                        ElevatedButton.icon(
                          onPressed: _shareStory,
                          icon: Icon(Icons.share, color: AppColors.goldDark, size: 18),
                          label: Text(
                            'Share this Story',
                            style: TextStyle(color: AppColors.goldDark),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.gold,
                            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                        ),
                      ],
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