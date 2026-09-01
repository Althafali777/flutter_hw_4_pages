import 'package:flutter/material.dart';
import 'package:flutter_hw_4_pages/models/onboardingmodel.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  List<OnboardingModel> pagelist = [
    OnboardingModel(
      img: 'assets/images/shopping.jpeg',
      title: "Easy Shopping",
      description:
          '''Online shopping allows consumers to purchase a wide range of products from the comfort of their home with the use of internet using phone or personal computer its the new ERA of shopping. the business term for it is E commerce''',
    ),
    OnboardingModel(
      img: 'assets/images/payment.jpeg',
      title: "Secure Payment",
      description:
          '''Online shopping allows consumers to purchase a wide range of products from the comfort of their home with the use of internet using phone or personal computer its the new ERA of shopping. the business term for it is E commerce''',
    ),
    OnboardingModel(
      img: 'assets/images/delivery.jpeg',
      title: "Quick Delivery",
      description:
          '''Online shopping allows consumers to purchase a wide range of products from the comfort of their home with the use of internet using phone or personal computer its the new ERA of shopping. the business term for it is E commerce''',
    ),
  ];
  int currentpage = 0;
  PageController _pageController = PageController(initialPage: 0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (value) {
                  setState(() {
                    currentpage=value;
                  });
                },
                itemCount: pagelist.length,
                itemBuilder: (BuildContext context, int index) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      child: Column(
                        children: [
                          Container(
                            height: MediaQuery.heightOf(context) / 2,
                            width: MediaQuery.widthOf(context),
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(pagelist[index].img),
                              ),
                              borderRadius: .circular(10),
                            ),
                          ),
                          SizedBox(height: 32),
                          Text(
                            "${pagelist[index].title}",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: .w700,
                              color: Colors.deepPurple,
                            ),
                          ),
                          SizedBox(height: 32),
                          Text(
                            '${pagelist[index].description}',
                            textAlign: TextAlign.justify,
                            maxLines: 3,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: .w400,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            ElevatedButton(
              onPressed: () {
                if (currentpage == pagelist.length - 1) {
                  //navigate to home
                } else {
                  _pageController.nextPage(
                    duration: Duration(seconds: 2),
                    curve: Curves.linear,
                  );
                }
              },
              child: Text(
                (currentpage == pagelist.length - 1) ? "GetStarted" : "Next",
              ),
              style: ElevatedButton.styleFrom(
                maximumSize: Size(300, 45),
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
