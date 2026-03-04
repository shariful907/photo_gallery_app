import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:photo_gallery_app/Text%20Style/Text_Style.dart';

class photoPage extends StatefulWidget {
  const photoPage({super.key});

  @override
  State<photoPage> createState() => _photoPageState();
}

class _photoPageState extends State<photoPage> {

  final List<String> images = [
    "https://scontent.fdac198-2.fna.fbcdn.net/v/t39.30808-6/631488362_25778040548516290_6616051568647820790_n.jpg?stp=dst-jpg_s590x590_tt6&_nc_cat=107&ccb=1-7&_nc_sid=13d280&_nc_eui2=AeEN9fPy1wUXSWhkF1NQEw01CmGxoAGJKScKYbGgAYkpJ8dO1U8Ne7uxZ3lO4RTO0qi03OMqEa-_W--8O0PjnX9W&_nc_ohc=6Ovu9S371XcQ7kNvwGe-H8o&_nc_oc=Adn68a1aNS6LTojyMC5jCLoBV4u1Bi5sQ5TprUiTyWrJkhwx1iEsnC--DkcqHNJsdxo&_nc_zt=23&_nc_ht=scontent.fdac198-2.fna&_nc_gid=BHq_RkMPCs34ESubqhpEyg&_nc_ss=8&oh=00_Afyh47sC3kamJ1m8X_9WxILhoDqe8-1hCx9PQv37r54z5g&oe=69AC9C9B",
    "https://scontent.fdac198-2.fna.fbcdn.net/v/t39.30808-1/481020843_9248915528522053_5588352790873193172_n.jpg?stp=c0.590.1369.1369a_dst-jpg_s200x200_tt6&_nc_cat=100&ccb=1-7&_nc_sid=1d2534&_nc_eui2=AeEV3fXT3VWHSxLyxJhLH8WqniZ5jAAYZxGeJnmMABhnEWoaeXo1PzY9M321c9wffmZtqxMMwEQ9d-axAximQVOQ&_nc_ohc=IuXtt_WZJdAQ7kNvwG-tcfD&_nc_oc=AdnzUHi_G8xBk9w0FseZxasre3NhxxBAj8dqotFGuMPfdZ4xdlkX3XBBJ_6n8fy_i-U&_nc_zt=24&_nc_ht=scontent.fdac198-2.fna&_nc_gid=upuNMcn2t4HuDMsO0UgP2Q&_nc_ss=8&oh=00_Afwsla4iwory9oOWbMIHTMI1_pGvvG5EGeH7J_NXMc_55w&oe=69ACA163",
    "https://scontent.fdac24-2.fna.fbcdn.net/v/t39.30808-6/633395963_25778033491850329_7891530015739140697_n.jpg?_nc_cat=108&ccb=1-7&_nc_sid=13d280&_nc_eui2=AeEmEByBgCi1Q3NZMVvLTHcsXNultR9Apbtc26W1H0CluyThctrXN137DD0KFqgNi6srcmSytF1ckR_4mjBffmxP&_nc_ohc=9HlFoqxraDEQ7kNvwEd1Ig_&_nc_oc=AdlNLTj8xRscMJsO5sqEEy9SYRoTDxD-USxC2sw7LJclc9jPBzhBtpNE4bbtRAZ3T98&_nc_zt=23&_nc_ht=scontent.fdac24-2.fna&_nc_gid=rUdTnjjwlwK38QMiuaUBvg&_nc_ss=8&oh=00_AfzZLrdItvmeQn6-rc70320te47fHcjEwzVuj2TCKXTc5Q&oe=69ACA85B",
    "https://scontent.fdac198-2.fna.fbcdn.net/v/t39.30808-6/630219155_25778037738516571_6220585159197898481_n.jpg?_nc_cat=107&ccb=1-7&_nc_sid=13d280&_nc_eui2=AeGl0jkUKn3f7JcmSnllp299XriALUDfzHpeuIAtQN_MetEicFJjwTpkkDou1qiAWGc2P6nGuYkwF9P7C_jlHtFt&_nc_ohc=1fSm9mRkKrIQ7kNvwH30Ljs&_nc_oc=AdlnOlWMExl_G3-W5Zy1rCpplFSZm9E2_ZD69NAlHiywUKcWfCdPCcwi7SEnrfRCk8I&_nc_zt=23&_nc_ht=scontent.fdac198-2.fna&_nc_gid=s6LNnLESeHEXnP30pisfGw&_nc_ss=8&oh=00_AfyktSNjhfhSekoojMHmd6UENnoBecLIR_LSRTHhQwIFkA&oe=69ACB5E0",
    "https://scontent.fdac198-2.fna.fbcdn.net/v/t39.30808-6/630720085_25778034275183584_2776564454715651715_n.jpg?_nc_cat=100&ccb=1-7&_nc_sid=13d280&_nc_eui2=AeFHcbpWiFnGb7SeNHifBgC_K33m7sZWBCErfebuxlYEIWMNsluXCxvXy6KHVAd7oKZCKWrmrwS2bJMnBMek6BkV&_nc_ohc=9VvEsD81ydkQ7kNvwEcZaXE&_nc_oc=Adk4gUh6uNDa7H1QDgf-kzFRZa0p3CB9DyH_K2F5iyJyzk92eCMOhlXzxFJx4X6w0eI&_nc_zt=23&_nc_ht=scontent.fdac198-2.fna&_nc_gid=UGPt3OvRh3kqJANoSaf3WA&_nc_ss=8&oh=00_Afxf3sopahS3VDVnBEazJPXsUfkrnWqa4eM5fvaWbnby3g&oe=69AC83EC",
    "https://scontent.fdac24-2.fna.fbcdn.net/v/t39.30808-6/629692878_25778042661849412_8563709114862662310_n.jpg?_nc_cat=111&ccb=1-7&_nc_sid=13d280&_nc_eui2=AeEydjbIYEfHBm3wyfJ7G8RLQcoFp3dv3mNBygWnd2_eY3lM8gLXW-bq_pGDeXRMJi1TjxM_INoU19ZFZJA3TYA3&_nc_ohc=vzwgfIv8A5IQ7kNvwEilx09&_nc_oc=AdkDY0-Q2I2X3_82q17wKUmk0oHoOYI8mGkpDZujVxnjX9Br55N3_u2MW3ZNBx4L2yw&_nc_zt=23&_nc_ht=scontent.fdac24-2.fna&_nc_gid=_dVw_4mPFTaDysiQ_uS5lg&_nc_ss=8&oh=00_AfxCXVZ_gUQeO6o2QVltr2dOfgkNjGkI3kXX_HH2k53ciA&oe=69AC8D38",
    "https://scontent.fdac24-2.fna.fbcdn.net/v/t39.30808-6/632166668_25778046748515670_7181627534537804510_n.jpg?_nc_cat=111&ccb=1-7&_nc_sid=13d280&_nc_eui2=AeFXu5tVW55AAGEsapmLMvfRj3z0vR7OjxSPfPS9Hs6PFA7oz0SblshmFycyidj9tNoARB6flO3SSWzmjHbBaMan&_nc_ohc=gJQFlFTmkP4Q7kNvwGieC2I&_nc_oc=AdmUemvcS7YrtdJ8nt8NxxrnASUAftwzohlqu-D56sETeNZl5IcLFCJZXjxlPuGzqKw&_nc_zt=23&_nc_ht=scontent.fdac24-2.fna&_nc_gid=ebTVjcjSsNm9VyPkO88T0g&_nc_ss=8&oh=00_AfxppX-_EgVpPYVm-BtZJ6uStqS-raBiI7PFVfcL9PXZfA&oe=69ACB134",
    "https://scontent.fdac24-5.fna.fbcdn.net/v/t39.30808-6/629679695_25778038331849845_3076927307081164271_n.jpg?_nc_cat=101&ccb=1-7&_nc_sid=13d280&_nc_eui2=AeHv1ybxc-bqUzUgKv-TXf-jeCWI8KpNAvh4JYjwqk0C-GzGwx-Sg0w01ppzrD9s90Ygic2E5eMQsfq1Y3xKAM-0&_nc_ohc=780nLVJIXIwQ7kNvwFPmRf7&_nc_oc=AdmCo4Yr3Px_Ztb3NqHKx-RnJKMUAb5iXa1GIoSGwkuwBuX86DFJfy3ll1Uu21v6IDw&_nc_zt=23&_nc_ht=scontent.fdac24-5.fna&_nc_gid=oxKo_ZTAukIg_3td78NqMQ&_nc_ss=8&oh=00_AfxZcOFMkIcRSovv4rzSGfM5KN9off2gP3ehuqAdBMaPjQ&oe=69AC89FC",
    "https://scontent.fdac24-5.fna.fbcdn.net/v/t39.30808-6/497884691_2154031121782100_1824063976474796233_n.jpg?stp=dst-jpg_s590x590_tt6&_nc_cat=102&ccb=1-7&_nc_sid=7b2446&_nc_eui2=AeFmxL2148WB490RjNNHHup_bYi7j5rIGQVtiLuPmsgZBQ-q0l0f1y7g3lS2ssP0iOhCwPo4whnZq7dD11V02q9F&_nc_ohc=CFOcuTpb-fwQ7kNvwHUHmzc&_nc_oc=AdnixFAFxwI4-7fDfMyiRvTepNft6qRh0_i28xlD7g-LdcFnwjpRoGRDK2Q2d9YsDtQ&_nc_zt=23&_nc_ht=scontent.fdac24-5.fna&_nc_gid=NDdw-hLkzBIRqxaQKXIVbA&_nc_ss=8&oh=00_AfwiT-kbsNDLFilu-z6DZWJASYnYGWjdyeNXDCZasp68FQ&oe=69AC8D6A",
    "https://scontent.fdac198-2.fna.fbcdn.net/v/t39.30808-6/568467627_24824325817221106_3990123833118599277_n.jpg?stp=c256.0.1536.1536a_dst-jpg_s206x206_tt6&_nc_cat=107&ccb=1-7&_nc_sid=a934a8&_nc_eui2=AeGE6TJMYGa0bQhBIQMDf3TWEgjmzKr19sMSCObMqvX2w2GXlQFSS17f6i7ut45mMz9wxinRcZQXk-RvoLGDiY2p&_nc_ohc=0HnJRuO_DmgQ7kNvwH6nI8I&_nc_oc=AdmThwDIWXXVmpdXl7Rt2r0vlcu5LGKXlQnYXdxX6-myrILshyW13JHT9xHeT1VAiJs&_nc_zt=23&_nc_ht=scontent.fdac198-2.fna&_nc_gid=0UX2D6ZN4danHGMPeEiMhg&_nc_ss=8&oh=00_Afx8On__WbFL7OOYqWx0KzRUnM18THlx1Sh-tZVcfR4ysQ&oe=69AD9B18"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      
      body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
                padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [

                  //Head Title
                  Align(alignment: Alignment.topLeft,
                    child: Text("Discover",
                        style: AppTextStyle.headTextB36
                    ),
                  ),

                  SizedBox(height: 15,),

                  //Sub Head Title  .
                  Align(
                    alignment: Alignment.topLeft,
                    child: Text("What's New Today",
                    style: AppTextStyle.subHeadBrowseSeeMoreBlack13
                    ),
                  ),

                  SizedBox(height: 15,),

                  //Recent Image Section
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      images[0],
                      height: 343,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),

                  SizedBox(height: 15,),

                  //User Information
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundImage: NetworkImage(images[1]),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(10, 0, 0, 0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Md. Shariful Islam",style: AppTextStyle.profileNameBoldBlack13),
                            Text("@Shariful",style: AppTextStyle.subProfileBlack11),
                          ],
                        ),
                      )
                    ],
                  ),

                  SizedBox(height: 40,),

                  //Browse All Image
                  Align(
                    alignment: Alignment.topLeft,
                    child: Text("BROWSE ALL",
                      style: AppTextStyle.subHeadBrowseSeeMoreBlack13
                    ),
                  ),

                  SizedBox(height: 15,),
                  Padding(padding: EdgeInsets.all(16),
                    child: MasonryGridView.count(
                      itemCount: images.length,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,

                      itemBuilder: (context, index){


                        bool isFristOrder = index ==0 || index ==4 || index == 5 || index == images.length - 1;

                        return SizedBox(
                          // height: isFristOrder ? 200 : 120,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.network(
                              images[index],
                              height: isFristOrder ? 220 : 310,
                              fit: BoxFit.cover,

                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  SizedBox(height: 20,),

                  //See More Button Section
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                        onPressed: (){},
                        style: OutlinedButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: 16),
                          side: BorderSide(color: Colors.black, width: 2),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child:
                        Text("SEE MORE",
                              style: AppTextStyle.subHeadBrowseSeeMoreBlack13
                            )
                    ),
                  )
                ],
              ),
            ),
          )
      ),
    );
  }
}
