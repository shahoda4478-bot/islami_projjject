import 'package:flutter/material.dart';
import 'package:islami_projjject/common/app_assets.dart';
import 'package:islami_projjject/common/app_colors.dart';
import 'package:islami_projjject/screens/tabs/Hadeth_tab.dart';
import 'package:islami_projjject/screens/tabs/quran_tab.dart';
import 'package:islami_projjject/screens/tabs/radio_tab.dart';
import 'package:islami_projjject/screens/tabs/sebha_tab.dart';
import 'package:islami_projjject/screens/tabs/time_tab.dart';

class HomeScreen extends StatefulWidget {
   HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
   int selectedIndex=0;
   List<Widget> tabs=[
    QuranTab(),
    HadethTab(),
    RadioTab(),
    SebhaTab(),
    TimeTab(),
   ];

  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
     var width=MediaQuery.of(context).size.width;

    return Stack(
      children: [
Image.asset(AppAssets.quranBg,
width: double.infinity,
height: double.infinity,
fit: BoxFit.fill,
),
Scaffold(
  bottomNavigationBar: BottomNavigationBar(
    backgroundColor: AppColors.PrimaryColor,
    type: BottomNavigationBarType.fixed,
    currentIndex: selectedIndex,
    onTap: (index){
      selectedIndex=index;
      setState(() {
        
      });

    },
    items: [
      BottomNavigationBarItem(
        icon: buildBottomNavTab(index: 0,
         iconName: AppAssets.iconQuran
         ),
        label: 'Quran',
      ),
            BottomNavigationBarItem(
        icon: buildBottomNavTab(index: 1,
         iconName: AppAssets.iconHadeth
         ),
        label: 'Hadeth',
      ),
            BottomNavigationBarItem(
        icon: buildBottomNavTab(index: 2,
         iconName: AppAssets.iconRadio
         ),
        label: 'Radio',
      ),
            BottomNavigationBarItem(
        icon: buildBottomNavTab(index: 3,
         iconName: AppAssets.iconSebha
         ),
        label: 'Sebha',
      ),
            BottomNavigationBarItem(
        icon: buildBottomNavTab(index: 4,
         iconName: AppAssets.iconTime
      ),
        label: 'Time',
      ),

    ],
  ),
  body: 
     Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding:  EdgeInsets.only(
            top:height*0.03,
            ),
          child: Image.asset(AppAssets.Logo,
          height:height*0.15,),
        ),
        Expanded(child: tabs[selectedIndex]),
      ],
    ),
)





  

      ],

    );
  }

  Widget buildBottomNavTab({required int index, required String iconName}) {
    if (selectedIndex == index) {
      return Container(
        padding: EdgeInsets.symmetric(vertical: 6, horizontal: 20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(60),
          color: AppColors.BlackBgColor,
        ),
        child: ImageIcon(AssetImage(iconName)),
      );
    } else {
      return ImageIcon(AssetImage(iconName));
    }
  }
}