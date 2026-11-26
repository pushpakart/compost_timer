import '../../core/constants/app_constants.dart';
import '../../models/batch_material.dart';
import '../../models/batch_phase.dart';
import '../../models/compost_batch.dart';
import '../../models/reminder_item.dart';

class RecipeSeed {
  const RecipeSeed({required this.recipe, required this.materials});

  final Map<String, dynamic> recipe;
  final List<Map<String, dynamic>> materials;
}

class SeedData {
  static List<RecipeSeed> generateRecipeSeeds() {
    const variantLabels = [
      'जलद',
      'समतोल',
      'समृद्ध',
      'आर्द्रता नियंत्रित',
      'उच्च उत्पादन',
    ];
    const dayAdjustments = [-4, 0, 3, 2, 5];
    const yieldAdjustments = [0.0, 1.5, 3.0, 2.0, 4.0];

    final blueprints = [
      _recipeBlueprint(
        name: 'स्वयंपाकघर कचरा कंपोस्ट',
        category: 'Kitchen Waste Compost',
        suitableFor: 'घरगुती ओला कचरा आणि लहान शहरी युनिट्स',
        description:
            'स्वयंपाकघरातील कचरा, सुकी पाने आणि सूक्ष्मजीव सक्रिय थर वापरून जलद विघटन करणारी रेसिपी.',
        totalDays: 42,
        yield: 36,
        moistureGuidance:
            '५० ते ६० टक्के ओलावा राखा; हाताने दाबल्यावर हलकी आर्द्रता जाणवावी.',
        turningInterval: 'प्रत्येक ४ ते ५ दिवसांनी',
        precautions: 'तेलकट अन्न, प्लास्टिक आणि धातू टाळा.',
        readySigns: 'मातीसारखा वास, गडद तपकिरी रंग आणि भुसभुशीत पोत.',
        usageGuide: 'भाजीपाला, घरगुती कुंड्या आणि नर्सरी मिश्रणासाठी वापरा.',
        preparationSteps:
            'ओला कचरा चिरा, कोरड्या पानांसह मिसळा, सूक्ष्मजीव द्रावण फवारा, थर लावा.',
        layeringProcess: '१ भाग ओला कचरा, १ भाग कार्बन थर आणि हलका शेणखत थर.',
        materials: const [
          {
            'name': 'स्वयंपाकघर कचरा',
            'category': 'Nitrogen source',
            'quantity': 18.0,
            'unit': 'kg',
          },
          {
            'name': 'सुकी पाने',
            'category': 'Carbon source',
            'quantity': 14.0,
            'unit': 'kg',
          },
          {
            'name': 'गोमूत्र द्रावण',
            'category': 'Activator',
            'quantity': 2.0,
            'unit': 'liter',
          },
        ],
      ),
      _recipeBlueprint(
        name: 'पर्णखत कंपोस्ट',
        category: 'Leaf Compost',
        suitableFor: 'बाग, उद्यान आणि गार्डन वेस्ट',
        description:
            'सुकी व हिरवी पाने समतोल ठेवून सेंद्रिय पत्री कंपोस्ट तयार करणारी पारंपरिक पद्धत.',
        totalDays: 55,
        yield: 44,
        moistureGuidance: 'थर ओलसर पण पाणी न झरणारा ठेवावा.',
        turningInterval: 'प्रत्येक ७ दिवसांनी',
        precautions: 'रासायनिक फवारणी झालेली पाने वेगळी ठेवा.',
        readySigns: 'पाने पूर्ण ओळखू येत नाहीत आणि मिश्रण गडद तपकिरी दिसते.',
        usageGuide: 'मृदा सेंद्रिय कर्ब वाढवण्यासाठी उत्कृष्ट.',
        preparationSteps: 'सुकी व हिरवी पाने कापून थर तयार करा, ओलावा तपासा.',
        layeringProcess: 'दोन थर सुकी पाने, एक थर हिरवी पाने, शेणखत आणि पाणी.',
        materials: const [
          {
            'name': 'सुकी पाने',
            'category': 'Carbon source',
            'quantity': 20.0,
            'unit': 'kg',
          },
          {
            'name': 'हिरवी पाने',
            'category': 'Nitrogen source',
            'quantity': 10.0,
            'unit': 'kg',
          },
          {
            'name': 'माती',
            'category': 'Mineral additive',
            'quantity': 5.0,
            'unit': 'kg',
          },
        ],
      ),
      _recipeBlueprint(
        name: 'गोबर कंपोस्ट',
        category: 'Cow Dung Compost',
        suitableFor: 'दुग्धव्यवसाय केंद्र आणि शेतीतील शेततळे',
        description:
            'गोबर, पेंढा आणि शेतातील कार्बन साहित्य वापरून स्थिर कंपोस्ट तयार करणारी रेसिपी.',
        totalDays: 50,
        yield: 48,
        moistureGuidance: 'मिश्रण ६० टक्क्यांपेक्षा जास्त ओले होऊ देऊ नका.',
        turningInterval: 'प्रत्येक ६ दिवसांनी',
        precautions:
            'ताजे गोबर थेट जास्त प्रमाणात न वापरता कार्बन स्रोत मिसळा.',
        readySigns: 'उष्णता कमी होते आणि ढिग मऊ व एकसमान दिसतो.',
        usageGuide: 'फळबागा, उस, डाळी आणि पालेभाज्यांसाठी वापरा.',
        preparationSteps: 'गोबर, पेंढा आणि थोडी माती मिसळून समतोल थर तयार करा.',
        layeringProcess: 'गोबर थर, पेंढा थर, माती आणि सूक्ष्मजीव द्रावण.',
        materials: const [
          {
            'name': 'गायीचे शेण',
            'category': 'Nitrogen source',
            'quantity': 22.0,
            'unit': 'kg',
          },
          {
            'name': 'पिकांचा अवशेष',
            'category': 'Carbon source',
            'quantity': 15.0,
            'unit': 'kg',
          },
          {
            'name': 'माती',
            'category': 'Mineral additive',
            'quantity': 4.0,
            'unit': 'kg',
          },
        ],
      ),
      _recipeBlueprint(
        name: 'वर्मी कंपोस्ट',
        category: 'Vermicompost',
        suitableFor: 'वर्मी बेड, शेतातील जैविक उत्पादन',
        description:
            'अर्धविघटित साहित्यावर गांडुळांच्या साहाय्याने उच्च दर्जाचे वर्मी कंपोस्ट तयार करणारी प्रक्रिया.',
        totalDays: 60,
        yield: 52,
        moistureGuidance: '६५ ते ७० टक्के आर्द्रता राखा; पाणी साचू देऊ नका.',
        turningInterval:
            'गांडुळे असताना पूर्ण पलटणे टाळा; वरचा थर हलका मोकळा करा.',
        precautions: 'थेट सूर्यप्रकाश आणि जास्त उष्णता टाळा.',
        readySigns: 'काळपट, दाणेदार, गंधरहित वर्मी कास्टिंग दिसते.',
        usageGuide: 'कुंड्या, रोपे, भाजीपाला व फुलांसाठी उत्कृष्ट.',
        preparationSteps: 'अर्धविघटित बेस तयार करा, गांडुळे सोडा, सावलीत ठेवा.',
        layeringProcess:
            'खाली कोरडा कार्बन थर, मध्ये ओलसर बेस आणि वर संरक्षण थर.',
        materials: const [
          {
            'name': 'अर्धविघटित शेणखत',
            'category': 'Nitrogen source',
            'quantity': 18.0,
            'unit': 'kg',
          },
          {
            'name': 'चिरलेली सुकी पाने',
            'category': 'Carbon source',
            'quantity': 10.0,
            'unit': 'kg',
          },
          {
            'name': 'ओलसर गोणी',
            'category': 'Moisture source',
            'quantity': 2.0,
            'unit': 'pieces',
          },
        ],
      ),
      _recipeBlueprint(
        name: 'खड्डा कंपोस्ट',
        category: 'Pit Compost',
        suitableFor: 'शेततळे आणि ग्रामीण कचरा व्यवस्थापन',
        description:
            'खड्ड्यात टप्प्याटप्प्याने साहित्य भरण्याची पारंपरिक, कमी खर्चिक पद्धत.',
        totalDays: 75,
        yield: 45,
        moistureGuidance: 'पावसाळ्यात निचरा आणि उन्हाळ्यात आर्द्रता राखा.',
        turningInterval: 'प्रत्येक १० ते १२ दिवसांनी',
        precautions: 'खड्ड्यात पाणी साचणार नाही याची खात्री करा.',
        readySigns: 'थर एकत्र येतात आणि ओलसर मातीसारखा वास येतो.',
        usageGuide: 'खेत सुधारणा आणि मोठ्या क्षेत्रासाठी वापरा.',
        preparationSteps: 'खड्डा तयार करा, साहित्य थराने भरा, मातीने झाका.',
        layeringProcess: 'कोरडा कचरा, ओले साहित्य, शेणखत द्रावण आणि माती.',
        materials: const [
          {
            'name': 'पिकांचा काडीकचरा',
            'category': 'Carbon source',
            'quantity': 25.0,
            'unit': 'kg',
          },
          {
            'name': 'हिरवा कचरा',
            'category': 'Nitrogen source',
            'quantity': 12.0,
            'unit': 'kg',
          },
          {
            'name': 'शेणपाणी',
            'category': 'Activator',
            'quantity': 3.0,
            'unit': 'liter',
          },
        ],
      ),
      _recipeBlueprint(
        name: 'ड्रम कंपोस्ट',
        category: 'Drum Compost',
        suitableFor: 'छोट्या जागेत घरगुती किंवा संस्थात्मक कंपोस्टिंग',
        description:
            'फिरत्या किंवा स्थिर ड्रममध्ये गंध नियंत्रणासह कंपोस्टिंग करणारी पद्धत.',
        totalDays: 38,
        yield: 34,
        moistureGuidance: 'ड्रम उघडताना मिश्रण चिकट वाटल्यास कार्बन जोडा.',
        turningInterval: 'दर २ ते ३ दिवसांनी हलकी उलथापालथ',
        precautions: 'जास्त ओला कचरा कार्बनशिवाय घालू नका.',
        readySigns: 'ड्रममधील मिश्रण हलके, मऊ आणि गंधरहित होते.',
        usageGuide: 'शहरी गृहनिर्माण सोसायटी आणि शाळांसाठी योग्य.',
        preparationSteps: 'ड्रमच्या तळाशी कार्बन थर, नंतर रोजचा ओला कचरा.',
        layeringProcess: '१ बादली ओला कचरा + १/२ बादली कार्बन पावडर.',
        materials: const [
          {
            'name': 'फळभाजी कचरा',
            'category': 'Nitrogen source',
            'quantity': 16.0,
            'unit': 'kg',
          },
          {
            'name': 'भुसा',
            'category': 'Carbon source',
            'quantity': 9.0,
            'unit': 'kg',
          },
          {
            'name': 'मायक्रोबियल कल्चर',
            'category': 'Activator',
            'quantity': 1.5,
            'unit': 'liter',
          },
        ],
      ),
      _recipeBlueprint(
        name: 'बोकाशी कंपोस्ट',
        category: 'Bokashi Compost',
        suitableFor: 'घरगुती स्वयंपाकघर कचरा आणि जलद पूर्व-विघटन',
        description:
            'बोकाशी ब्रॅन वापरून बंद पात्रात पूर्व-विघटन करणारी आंबवणी-आधारित रेसिपी.',
        totalDays: 24,
        yield: 30,
        moistureGuidance: 'पात्रात पाणी साचल्यास लिचेट वेगळे काढा.',
        turningInterval:
            'पूर्ण उलथापालथ नाही; अंतिम माती मिश्रणावेळी एकदा करा.',
        precautions: 'पात्र घट्ट बंद ठेवा आणि हवेचा प्रवेश कमी ठेवा.',
        readySigns:
            'आंबूस वास कमी होतो आणि नंतर मातीमध्ये मिसळल्यावर साहित्य मऊ होते.',
        usageGuide:
            'मातीमध्ये अंतिम मुरवणीसाठी आणि कुंड्यांमध्ये बेस मिक्स म्हणून.',
        preparationSteps:
            'प्रत्येक ओल्या कचर्यावर बोकाशी भुसा शिंपडा आणि दाबा.',
        layeringProcess: 'ओला कचरा, बोकाशी भुसा, दाबून बंद करा.',
        materials: const [
          {
            'name': 'स्वयंपाकघर कचरा',
            'category': 'Nitrogen source',
            'quantity': 14.0,
            'unit': 'kg',
          },
          {
            'name': 'बोकाशी भुसा',
            'category': 'Activator',
            'quantity': 2.5,
            'unit': 'kg',
          },
          {
            'name': 'कोरडी पाने',
            'category': 'Carbon source',
            'quantity': 6.0,
            'unit': 'kg',
          },
        ],
      ),
      _recipeBlueprint(
        name: 'शेती अवशेष कंपोस्ट',
        category: 'Farm Residue Compost',
        suitableFor: 'मिश्र शेती अवशेष आणि मोठे शेत ढीग',
        description:
            'काडीकचरा, हिरवा माल आणि सूक्ष्मजीवांचा वापर करून शेतातील उरलेला जैविक माल पुन्हा वापरण्याची रचना.',
        totalDays: 68,
        yield: 43,
        moistureGuidance: 'मोठ्या ढिगात आतली आर्द्रता नियमित तपासा.',
        turningInterval: 'प्रत्येक ८ दिवसांनी',
        precautions: 'जाड काडीकचरा चिरूनच वापरा.',
        readySigns:
            'कच्च्या तुकड्यांचा आकार कमी होतो आणि ढिगाचा रंग एकसमान होतो.',
        usageGuide: 'मातीची रचना सुधारण्यासाठी आणि हंगामी पिकांसाठी उत्तम.',
        preparationSteps:
            'अवशेष चिरा, हिरव्या साहित्याबरोबर समतोल करा, द्रावण फवारा.',
        layeringProcess: 'जाड कार्बन थर, हिरवा माल, अॅक्टिव्हेटर आणि माती.',
        materials: const [
          {
            'name': 'पिकांचे अवशेष',
            'category': 'Carbon source',
            'quantity': 28.0,
            'unit': 'kg',
          },
          {
            'name': 'हिरवा चारा कचरा',
            'category': 'Nitrogen source',
            'quantity': 14.0,
            'unit': 'kg',
          },
          {
            'name': 'जीवामृत द्रावण',
            'category': 'Activator',
            'quantity': 4.0,
            'unit': 'liter',
          },
        ],
      ),
      _recipeBlueprint(
        name: 'ऊस पालापाचोळा कंपोस्ट',
        category: 'Sugarcane Trash Compost',
        suitableFor: 'ऊस पट्टा आणि साखर कारखाना परिसर',
        description:
            'ऊसाच्या पाचटाला नत्र स्रोत व द्रावणासह वेगाने कंपोस्टमध्ये रूपांतरित करणारी प्रक्रिया.',
        totalDays: 72,
        yield: 41,
        moistureGuidance: 'जाड पाचट असल्याने प्रत्येक पलटणीनंतर पाणी शिंपडा.',
        turningInterval: 'प्रत्येक ७ ते ८ दिवसांनी',
        precautions: 'जाड पाचट जास्त लांब असल्यास तुकडे करा.',
        readySigns: 'तंतुमय पाचट तुटक आणि गडद होतो.',
        usageGuide: 'ऊस, केळी आणि भाजीपाला क्षेत्रात वापरा.',
        preparationSteps: 'पाचट भिजवा, नत्रयुक्त साहित्य मिसळा आणि थर लावा.',
        layeringProcess: 'ऊस पाचट, शेणखत, हिरवे साहित्य, पाणी.',
        materials: const [
          {
            'name': 'ऊस पाचट',
            'category': 'Carbon source',
            'quantity': 30.0,
            'unit': 'kg',
          },
          {
            'name': 'गायीचे शेण',
            'category': 'Nitrogen source',
            'quantity': 12.0,
            'unit': 'kg',
          },
          {
            'name': 'गुळ द्रावण',
            'category': 'Activator',
            'quantity': 2.5,
            'unit': 'liter',
          },
        ],
      ),
      _recipeBlueprint(
        name: 'फुलकचरा कंपोस्ट',
        category: 'Flower Waste Compost',
        suitableFor: 'मंदिर, बाजार आणि फुलप्रक्रिया युनिट्स',
        description:
            'फुलकचरा, पाने आणि कार्बन साहित्य वापरून सुगंधी जैविक कचऱ्याचे स्वच्छ विघटन.',
        totalDays: 32,
        yield: 35,
        moistureGuidance: 'ओले फूलकचरेमुळे प्रत्येक थरावर कोरडा कार्बन घाला.',
        turningInterval: 'प्रत्येक ४ दिवसांनी',
        precautions: 'प्लास्टिक दोरे किंवा सजावट साहित्य वेगळे काढा.',
        readySigns: 'फुलांची रंगीत ओळख कमी होते आणि मातीसारखा वास येतो.',
        usageGuide: 'सजावटीच्या बागांसाठी व कुंड्यांसाठी योग्य.',
        preparationSteps:
            'फूलकचरा चाळा, अनावश्यक वस्तू काढा, कोरड्या पानांबरोबर मिसळा.',
        layeringProcess: 'फूलकचरा, कोरडी पाने, माती, सूक्ष्मजीव स्प्रे.',
        materials: const [
          {
            'name': 'फूलकचरा',
            'category': 'Nitrogen source',
            'quantity': 15.0,
            'unit': 'kg',
          },
          {
            'name': 'कोरडी पाने',
            'category': 'Carbon source',
            'quantity': 11.0,
            'unit': 'kg',
          },
          {
            'name': 'राख',
            'category': 'Mineral additive',
            'quantity': 1.5,
            'unit': 'kg',
          },
        ],
      ),
      _recipeBlueprint(
        name: 'फळकचरा कंपोस्ट',
        category: 'Fruit Waste Compost',
        suitableFor: 'फळ मंडई आणि प्रक्रिया केंद्र',
        description:
            'फळांच्या उरलेल्या साली, गर आणि कोरड्या थरांचा वापर करून पोषक कंपोस्ट तयार करणारी रेसिपी.',
        totalDays: 36,
        yield: 33,
        moistureGuidance:
            'गोड फळकचरा असल्याने माश्या टाळण्यासाठी लगेच झाकणारा थर द्या.',
        turningInterval: 'प्रत्येक ३ ते ४ दिवसांनी',
        precautions: 'साइट्रस साली जास्त प्रमाणात टाकू नका.',
        readySigns: 'फळाचे तुकडे मऊ होऊन ओळखू येत नाहीत.',
        usageGuide: 'फुलझाडे आणि बागेच्या मातीसाठी योग्य.',
        preparationSteps: 'फळकचरा चिरा, कोरडी पाने आणि भुसा मिसळा.',
        layeringProcess: 'फळकचरा, कार्बन थर, सूक्ष्मजीव द्रावण, माती.',
        materials: const [
          {
            'name': 'फळकचरा',
            'category': 'Nitrogen source',
            'quantity': 17.0,
            'unit': 'kg',
          },
          {
            'name': 'भुसा',
            'category': 'Carbon source',
            'quantity': 9.0,
            'unit': 'kg',
          },
          {
            'name': 'माती',
            'category': 'Mineral additive',
            'quantity': 2.0,
            'unit': 'kg',
          },
        ],
      ),
      _recipeBlueprint(
        name: 'कोंबडी खत कंपोस्ट',
        category: 'Poultry Litter Compost',
        suitableFor: 'कुक्कुटपालन केंद्रे आणि उच्च नत्रयुक्त मिश्रण',
        description:
            'कोंबडी खत, कार्बन स्रोत आणि सूक्ष्मजीव थरांनी नियंत्रित उष्ण विघटन करणारी रेसिपी.',
        totalDays: 48,
        yield: 50,
        moistureGuidance: 'जास्त उष्णता वाढल्यास ओलावा संतुलित ठेवा.',
        turningInterval: 'प्रत्येक ५ दिवसांनी',
        precautions: 'ताजे कोंबडी खत थेट पिकात वापरू नका.',
        readySigns: 'तीव्र वास कमी होतो आणि ढिग गडद दाणेदार होतो.',
        usageGuide: 'धान्य, मका आणि ऊसासाठी उपयुक्त.',
        preparationSteps: 'कोंबडी खत कार्बन थरासह समतोल करा, द्रावण फवारा.',
        layeringProcess: 'कार्बन थर, कोंबडी खत, माती, द्रावण.',
        materials: const [
          {
            'name': 'कोंबडी खत',
            'category': 'Nitrogen source',
            'quantity': 14.0,
            'unit': 'kg',
          },
          {
            'name': 'सुके भुस्कट',
            'category': 'Carbon source',
            'quantity': 16.0,
            'unit': 'kg',
          },
          {
            'name': 'मायक्रोबियल कल्चर',
            'category': 'Activator',
            'quantity': 1.0,
            'unit': 'liter',
          },
        ],
      ),
      _recipeBlueprint(
        name: 'शेळी खत कंपोस्ट',
        category: 'Goat Manure Compost',
        suitableFor: 'लहान पशुपालन युनिट्स आणि बागायत',
        description:
            'शेळी खतास कार्बन व आर्द्रता संतुलन देऊन तयार केलेले पोषक सेंद्रिय खत.',
        totalDays: 46,
        yield: 47,
        moistureGuidance: 'शेळी खत कोरडे असल्यास पाणी फवारून थर सक्रिय करा.',
        turningInterval: 'प्रत्येक ६ दिवसांनी',
        precautions: 'फार कोरडे मिश्रण ठेवल्यास विघटन मंदावते.',
        readySigns: 'गडद तपकिरी, गंधरहित आणि हलके दाणेदार स्वरूप येते.',
        usageGuide: 'भाजीपाला, डाळी आणि बागायतीसाठी चांगले.',
        preparationSteps: 'शेळी खत पेंढा व पाण्याने मुरवून ठेवा.',
        layeringProcess: 'कार्बन थर, शेळी खत, ओलावा, माती.',
        materials: const [
          {
            'name': 'शेळी खत',
            'category': 'Nitrogen source',
            'quantity': 16.0,
            'unit': 'kg',
          },
          {
            'name': 'गव्हाचे भुस्कट',
            'category': 'Carbon source',
            'quantity': 12.0,
            'unit': 'kg',
          },
          {
            'name': 'पाणी',
            'category': 'Moisture source',
            'quantity': 3.0,
            'unit': 'liter',
          },
        ],
      ),
      _recipeBlueprint(
        name: 'तांदूळ पेंढा कंपोस्ट',
        category: 'Paddy Straw Compost',
        suitableFor: 'धान क्षेत्रातील पेंढा व्यवस्थापन',
        description:
            'तांदूळ पेंढा, नत्र आणि सूक्ष्मजीव थर वापरून शेतातच विघटन घडवणारी पद्धत.',
        totalDays: 70,
        yield: 40,
        moistureGuidance: 'पेंढ्याला आधी भिजवणे आवश्यक.',
        turningInterval: 'प्रत्येक ८ ते ९ दिवसांनी',
        precautions: 'जास्त लांब पेंढा चिरून वापरा.',
        readySigns: 'पेंढ्याचे तंतू तुटून मऊ झालेले दिसतात.',
        usageGuide: 'धान, भाजीपाला आणि शेतमाती सुधारण्यासाठी वापरा.',
        preparationSteps: 'पेंढा भिजवा, शेणखत व हिरवा माल मिसळा.',
        layeringProcess: 'भिजवलेला पेंढा, शेणखत, हिरवे साहित्य, माती.',
        materials: const [
          {
            'name': 'तांदूळ पेंढा',
            'category': 'Carbon source',
            'quantity': 26.0,
            'unit': 'kg',
          },
          {
            'name': 'गायीचे शेण',
            'category': 'Nitrogen source',
            'quantity': 10.0,
            'unit': 'kg',
          },
          {
            'name': 'जीवामृत',
            'category': 'Activator',
            'quantity': 3.0,
            'unit': 'liter',
          },
        ],
      ),
      _recipeBlueprint(
        name: 'गहू पेंढा कंपोस्ट',
        category: 'Wheat Straw Compost',
        suitableFor: 'गहू काडीकचरा व्यवस्थापन',
        description:
            'गव्हाच्या पेंढ्याला सक्रिय द्रावण आणि नत्र स्रोतासह मुरवून तयार केलेले कंपोस्ट.',
        totalDays: 66,
        yield: 41,
        moistureGuidance: 'प्रत्येक पलटणीनंतर हलका ओलावा द्या.',
        turningInterval: 'प्रत्येक ७ दिवसांनी',
        precautions: 'घट्ट ढिग होणार नाही याची काळजी घ्या.',
        readySigns: 'पेंढा चुरगळल्यावर सहज तुटतो आणि रंग गडद दिसतो.',
        usageGuide: 'धान्य, कडधान्य आणि हंगामी पिकांसाठी.',
        preparationSteps: 'पेंढा, नत्र स्रोत आणि मातीचे थर करा.',
        layeringProcess: 'गव्हाचा पेंढा, शेणखत, ओलावा, राख.',
        materials: const [
          {
            'name': 'गव्हाचा पेंढा',
            'category': 'Carbon source',
            'quantity': 24.0,
            'unit': 'kg',
          },
          {
            'name': 'शेणखत',
            'category': 'Nitrogen source',
            'quantity': 11.0,
            'unit': 'kg',
          },
          {
            'name': 'राख',
            'category': 'Mineral additive',
            'quantity': 1.5,
            'unit': 'kg',
          },
        ],
      ),
      _recipeBlueprint(
        name: 'केळी अवशेष कंपोस्ट',
        category: 'Banana Waste Compost',
        suitableFor: 'केळी बाग आणि फळप्रक्रिया कचरा',
        description:
            'केळीच्या खोड, पाने आणि फळ अवशेषांचा वापर करून पोटॅशयुक्त कंपोस्ट तयार करणे.',
        totalDays: 58,
        yield: 46,
        moistureGuidance:
            'केळी साहित्य पाणीयुक्त असल्याने अतिरिक्त कार्बन जोडा.',
        turningInterval: 'प्रत्येक ५ दिवसांनी',
        precautions: 'जाड खोड तुकडे करून वापरा.',
        readySigns: 'खोडाचे तंतू मऊ होतात आणि वास सौम्य होतो.',
        usageGuide: 'केळी, भाजीपाला आणि फुलांसाठी उपयुक्त.',
        preparationSteps: 'केळी अवशेष चिरा, भुसा आणि सक्रिय द्रावण मिसळा.',
        layeringProcess: 'केळी कचरा, कार्बन थर, शेणखत, माती.',
        materials: const [
          {
            'name': 'केळी अवशेष',
            'category': 'Moisture source',
            'quantity': 20.0,
            'unit': 'kg',
          },
          {
            'name': 'भुसा',
            'category': 'Carbon source',
            'quantity': 12.0,
            'unit': 'kg',
          },
          {
            'name': 'गायीचे शेण',
            'category': 'Nitrogen source',
            'quantity': 8.0,
            'unit': 'kg',
          },
        ],
      ),
      _recipeBlueprint(
        name: 'नारळ अवशेष कंपोस्ट',
        category: 'Coconut Waste Compost',
        suitableFor: 'नारळ बागायती आणि कोयर/हस्क कचरा',
        description:
            'नारळ करवंट्या, शेंड्या आणि नत्रयुक्त साहित्य यांचा वापर करून दीर्घकालीन पण समृद्ध कंपोस्ट.',
        totalDays: 82,
        yield: 39,
        moistureGuidance: 'कोयर व हस्क आधी ओले करून मऊ करावेत.',
        turningInterval: 'प्रत्येक १० दिवसांनी',
        precautions: 'जाड करवंट्या छोट्या तुकड्यांत वापरा.',
        readySigns: 'तंतुमय भाग कमी होऊन मिश्रण मातीसारखे दिसते.',
        usageGuide: 'फळबाग, कोको, मिरी आणि बागायती क्षेत्रासाठी.',
        preparationSteps: 'करवंट्या भिजवा, शेणखत मिसळा, साच्यात ठेवा.',
        layeringProcess: 'कोयर/हस्क, गोबर, माती, पाणी.',
        materials: const [
          {
            'name': 'नारळ करवंट्या',
            'category': 'Carbon source',
            'quantity': 28.0,
            'unit': 'kg',
          },
          {
            'name': 'गायीचे शेण',
            'category': 'Nitrogen source',
            'quantity': 10.0,
            'unit': 'kg',
          },
          {
            'name': 'पाणी',
            'category': 'Moisture source',
            'quantity': 4.0,
            'unit': 'liter',
          },
        ],
      ),
      _recipeBlueprint(
        name: 'जीवामृत आधारित कंपोस्ट',
        category: 'Jeevamrut Compost',
        suitableFor: 'नैसर्गिक शेती पद्धती',
        description:
            'जीवामृताच्या वापराने सूक्ष्मजीव सक्रियता वाढवून कंपोस्ट तयार करणारी नैसर्गिक प्रक्रिया.',
        totalDays: 44,
        yield: 42,
        moistureGuidance: 'जीवामृत फवारणीनंतर थर झाकून ठेवा.',
        turningInterval: 'प्रत्येक ५ दिवसांनी',
        precautions: 'जीवामृत ताजे वापरावे.',
        readySigns: 'थर जलद मऊ होतात आणि उष्णता संतुलित राहते.',
        usageGuide: 'नैसर्गिक शेतीतील सर्व पिकांसाठी.',
        preparationSteps: 'कार्बन-नत्र थरांवर जीवामृत फवारून मुरवा.',
        layeringProcess: 'कोरडा थर, हिरवा थर, जीवामृत, माती.',
        materials: const [
          {
            'name': 'पिक अवशेष',
            'category': 'Carbon source',
            'quantity': 18.0,
            'unit': 'kg',
          },
          {
            'name': 'हिरवा कचरा',
            'category': 'Nitrogen source',
            'quantity': 12.0,
            'unit': 'kg',
          },
          {
            'name': 'जीवामृत',
            'category': 'Activator',
            'quantity': 4.0,
            'unit': 'liter',
          },
        ],
      ),
      _recipeBlueprint(
        name: 'घन जीवामृत मिश्रण',
        category: 'Ghana Jeevamrut Mix',
        suitableFor: 'घन जीवामृत वापरणारी शेत व्यवस्थापन पद्धत',
        description:
            'घन जीवामृत, शेणखत व कोरड्या थरांचा वापर करून सूक्ष्मजीव समृद्ध कंपोस्ट तयार करणे.',
        totalDays: 40,
        yield: 45,
        moistureGuidance: 'घन जीवामृत मिसळल्यानंतर हलक्या पाण्याने सक्रिय करा.',
        turningInterval: 'प्रत्येक ५ ते ६ दिवसांनी',
        precautions: 'घन जीवामृत एकाच ठिकाणी साचू देऊ नका.',
        readySigns: 'मिश्रणात एकसारखी दाणेदारता आणि भुसभुशीतपणा दिसतो.',
        usageGuide: 'भाजीपाला, फळबाग आणि नर्सरीसाठी वापरता येते.',
        preparationSteps: 'घन जीवामृत चुरा, कार्बन थरात समान पसरवा.',
        layeringProcess: 'कार्बन थर, घन जीवामृत, हिरवा थर, माती.',
        materials: const [
          {
            'name': 'घन जीवामृत',
            'category': 'Activator',
            'quantity': 6.0,
            'unit': 'kg',
          },
          {
            'name': 'सुकी पाने',
            'category': 'Carbon source',
            'quantity': 14.0,
            'unit': 'kg',
          },
          {
            'name': 'गायीचे शेण',
            'category': 'Nitrogen source',
            'quantity': 10.0,
            'unit': 'kg',
          },
        ],
      ),
      _recipeBlueprint(
        name: 'NADEP कंपोस्ट',
        category: 'NADEP Compost',
        suitableFor: 'इंटा-बांधणी केलेले मोठे सेंद्रिय खते युनिट्स',
        description:
            'NADEP रचनेत थर आणि वायुप्रवाह राखून मोठ्या प्रमाणावर तयार होणारा कंपोस्ट.',
        totalDays: 90,
        yield: 47,
        moistureGuidance: 'NADEP संरचनेत समान ओलावा राहील याची काळजी घ्या.',
        turningInterval: 'सामान्यतः मर्यादित; बाहेरील तपासणीनुसार',
        precautions: 'भिंतीतील हवेचे छिद्र बंद करू नका.',
        readySigns: 'संपूर्ण रचना एकसमान गडद तपकिरी स्वरूपात दिसते.',
        usageGuide: 'मोठ्या शेत क्षेत्रासाठी अत्यंत उपयुक्त.',
        preparationSteps: 'NADEP संरचना भरा, छिद्रित वायुवहन ठेवा, पाणी द्या.',
        layeringProcess: 'कार्बन, नत्र, माती, पाणी असे पुनरावृत्त थर.',
        materials: const [
          {
            'name': 'शेत अवशेष',
            'category': 'Carbon source',
            'quantity': 35.0,
            'unit': 'kg',
          },
          {
            'name': 'गायीचे शेण',
            'category': 'Nitrogen source',
            'quantity': 15.0,
            'unit': 'kg',
          },
          {
            'name': 'माती',
            'category': 'Mineral additive',
            'quantity': 10.0,
            'unit': 'kg',
          },
        ],
      ),
      _recipeBlueprint(
        name: 'चर कंपोस्ट',
        category: 'Trench Compost',
        suitableFor: 'भाजीपाला पट्टा आणि जलसंवर्धन क्षेत्र',
        description:
            'चरात किंवा ट्रेंचमध्ये जैविक साहित्य भरण्याची कमी देखभाल पद्धत.',
        totalDays: 62,
        yield: 43,
        moistureGuidance: 'चरातील निचरा व्यवस्थित ठेवा.',
        turningInterval: 'प्रत्येक ९ दिवसांनी किंवा गरजेनुसार',
        precautions: 'जड पावसात झाकणाची व्यवस्था करा.',
        readySigns: 'चरातील साहित्य मऊ, गडद व गंधरहित होते.',
        usageGuide: 'भाजीपाला बेड आणि झाडांच्या ओळींसाठी.',
        preparationSteps: 'चर उघडा, थर लावा, मातीने अंशतः झाका.',
        layeringProcess: 'कोरडा थर, हिरवा थर, द्रावण, माती.',
        materials: const [
          {
            'name': 'भाजीपाला कचरा',
            'category': 'Nitrogen source',
            'quantity': 16.0,
            'unit': 'kg',
          },
          {
            'name': 'सुके अवशेष',
            'category': 'Carbon source',
            'quantity': 18.0,
            'unit': 'kg',
          },
          {
            'name': 'पाणी',
            'category': 'Moisture source',
            'quantity': 3.5,
            'unit': 'liter',
          },
        ],
      ),
      _recipeBlueprint(
        name: 'नर्सरी कंपोस्ट',
        category: 'Nursery Compost',
        suitableFor: 'रोपवाटिका, पॉलीबॅग मिक्स आणि कुंड्या',
        description:
            'हलका, गंधरहित आणि सूक्ष्म कणांचा कंपोस्ट तयार करण्यावर भर देणारी प्रक्रिया.',
        totalDays: 34,
        yield: 38,
        moistureGuidance: 'अंतिम मुरवणी टप्प्यात ओलावा कमी ठेवा.',
        turningInterval: 'प्रत्येक ४ ते ५ दिवसांनी',
        precautions: 'मोठे तुकडे गाळून टाका.',
        readySigns: 'भुसभुशीत, चाळणीयोग्य आणि हलका मिश्रण.',
        usageGuide: 'रोपे, ट्रे, कुंड्या आणि बियाणे पेरणी मिश्रणासाठी.',
        preparationSteps:
            'सूक्ष्म कापलेले साहित्य वापरा, चाळणीयोग्य कंपोस्ट तयार करा.',
        layeringProcess: 'सूक्ष्म कार्बन थर, शेणखत, माती, पाणी.',
        materials: const [
          {
            'name': 'चिरलेली पाने',
            'category': 'Carbon source',
            'quantity': 12.0,
            'unit': 'kg',
          },
          {
            'name': 'कुजलेले शेणखत',
            'category': 'Nitrogen source',
            'quantity': 10.0,
            'unit': 'kg',
          },
          {
            'name': 'माती',
            'category': 'Mineral additive',
            'quantity': 6.0,
            'unit': 'kg',
          },
        ],
      ),
      _recipeBlueprint(
        name: 'मिश्र सेंद्रिय शेत कंपोस्ट',
        category: 'Mixed Organic Farm Compost',
        suitableFor: 'मिश्र शेत कचरा आणि बहुफसली पद्धती',
        description:
            'शेतातील विविध जैविक स्रोत एकत्र करून संतुलित पोषक कंपोस्ट तयार करणारी सर्वसमावेशक रचना.',
        totalDays: 64,
        yield: 46,
        moistureGuidance:
            'विविध साहित्यामुळे प्रत्येक पलटणीत ओलावा तपासणे आवश्यक.',
        turningInterval: 'प्रत्येक ६ ते ७ दिवसांनी',
        precautions: 'अतिओलसर आणि अतिशय कोरडे साहित्य समान प्रमाणात ठेवा.',
        readySigns: 'एकसमान रंग, मातीसारखा वास आणि कमी उष्णता.',
        usageGuide: 'बहुतेक सर्व पिकांमध्ये बेस सेंद्रिय खत म्हणून वापरा.',
        preparationSteps:
            'सर्व साहित्य वर्गीकृत करा, आकार कमी करा आणि समतोल करा.',
        layeringProcess:
            'कार्बन स्रोत, नत्र स्रोत, अॅक्टिव्हेटर, माती आणि ओलावा.',
        materials: const [
          {
            'name': 'शेतातील मिश्र कचरा',
            'category': 'Carbon source',
            'quantity': 22.0,
            'unit': 'kg',
          },
          {
            'name': 'गोबर',
            'category': 'Nitrogen source',
            'quantity': 12.0,
            'unit': 'kg',
          },
          {
            'name': 'जीवामृत',
            'category': 'Activator',
            'quantity': 3.0,
            'unit': 'liter',
          },
        ],
      ),
      _recipeBlueprint(
        name: 'टँक कंपोस्ट',
        category: 'Tank Compost',
        suitableFor: 'सिमेंट टँक आणि संस्थात्मक जैविक कचरा',
        description:
            'नियंत्रित टँक संरचनेत गंध, ओलावा आणि वायुवहन सांभाळून तयार होणारा कंपोस्ट.',
        totalDays: 45,
        yield: 37,
        moistureGuidance: 'तळाशी निचरा राखा; पाणी अडकू देऊ नका.',
        turningInterval: 'प्रत्येक ५ दिवसांनी',
        precautions: 'टँक अतिभरू नका.',
        readySigns: 'खालच्या थरापासून एकसमान गडद स्वरूप दिसते.',
        usageGuide: 'नगरपालिका कचरा व्यवस्थापनासाठी उपयुक्त.',
        preparationSteps:
            'टँक कोरड्या थराने तयार करा, ओले साहित्य टप्प्याटप्प्याने भरा.',
        layeringProcess: 'भुसा, ओला कचरा, अॅक्टिव्हेटर, माती.',
        materials: const [
          {
            'name': 'ओला सेंद्रिय कचरा',
            'category': 'Nitrogen source',
            'quantity': 18.0,
            'unit': 'kg',
          },
          {
            'name': 'भुसा',
            'category': 'Carbon source',
            'quantity': 10.0,
            'unit': 'kg',
          },
          {
            'name': 'सूक्ष्मजीव द्रावण',
            'category': 'Activator',
            'quantity': 2.0,
            'unit': 'liter',
          },
        ],
      ),
      _recipeBlueprint(
        name: 'वर्मी बेड पोषक मिश्रण',
        category: 'Vermi Bed Compost',
        suitableFor: 'व्यावसायिक वर्मी बेड',
        description:
            'वर्मी बेडमध्ये स्थिर तापमान व ओलावा राखून सूक्ष्म दाणेदार उत्पादन देणारी रचना.',
        totalDays: 58,
        yield: 53,
        moistureGuidance: 'बे्डवर पाण्याची धुकी द्या; थेट ओतू नका.',
        turningInterval: 'पूर्ण पलटण टाळा; वरचे थर सैल करा.',
        precautions: 'उष्णता ३०°C पेक्षा जास्त होणार नाही याची काळजी घ्या.',
        readySigns: 'गांडुळ कास्टिंग दाणेदार आणि समान दिसते.',
        usageGuide: 'उच्च मूल्य पिके, नर्सरी आणि पॉलीहाऊससाठी.',
        preparationSteps: 'पूर्व-कंपोस्ट बेस थंड करून बेडमध्ये भरा.',
        layeringProcess: 'खाली बेडिंग, मध्ये बेस कंपोस्ट, वर ओलसर आच्छादन.',
        materials: const [
          {
            'name': 'पूर्व-कंपोस्ट बेस',
            'category': 'Nitrogen source',
            'quantity': 20.0,
            'unit': 'kg',
          },
          {
            'name': 'कापूस/गोणी तुकडे',
            'category': 'Bulking agent',
            'quantity': 4.0,
            'unit': 'kg',
          },
          {
            'name': 'पाणी धुकी',
            'category': 'Moisture source',
            'quantity': 2.0,
            'unit': 'liter',
          },
        ],
      ),
      _recipeBlueprint(
        name: 'संयुक्त बाग कंपोस्ट',
        category: 'Mixed Garden Compost',
        suitableFor: 'बाग, लॉन, पाने, फुलकचरा आणि फळकचरा',
        description:
            'घरगुती आणि बागेतील मिश्र सेंद्रिय कचऱ्यावर आधारित संतुलित कंपोस्ट रेसिपी.',
        totalDays: 40,
        yield: 39,
        moistureGuidance: 'प्रत्येक नवीन थरावर कोरडा संरक्षक थर द्या.',
        turningInterval: 'प्रत्येक ४ ते ५ दिवसांनी',
        precautions: 'जाड फांद्या लहान करून घाला.',
        readySigns: 'लॉन व पानांच्या तुकड्यांची ओळख नाहीशी होते.',
        usageGuide: 'लॉन, भाजीपाला आणि सजावटीच्या झाडांसाठी.',
        preparationSteps: 'बागेतील कचरा निवडा, चिरा आणि थरात भरा.',
        layeringProcess: 'बाग कचरा, सुकी पाने, माती, अॅक्टिव्हेटर.',
        materials: const [
          {
            'name': 'बाग कचरा',
            'category': 'Carbon source',
            'quantity': 15.0,
            'unit': 'kg',
          },
          {
            'name': 'फुलकचरा',
            'category': 'Nitrogen source',
            'quantity': 8.0,
            'unit': 'kg',
          },
          {
            'name': 'माती',
            'category': 'Mineral additive',
            'quantity': 3.0,
            'unit': 'kg',
          },
        ],
      ),
      _recipeBlueprint(
        name: 'ऊर्जित जैविक मिश्रण',
        category: 'Enriched Organic Mix',
        suitableFor: 'उच्च उत्पादनासाठी पूरक कंपोस्ट',
        description:
            'खनिज पूरक, कार्बन-नत्र संतुलन आणि सूक्ष्मजीव सक्रियतेवर भर देणारे समृद्ध मिश्रण.',
        totalDays: 52,
        yield: 49,
        moistureGuidance: 'खनिज मिश्रण घालताना ओलावा हलका वाढवा.',
        turningInterval: 'प्रत्येक ५ ते ६ दिवसांनी',
        precautions: 'खनिज पूरक जास्त प्रमाणात घालू नका.',
        readySigns: 'भुसभुशीत, एकसमान आणि गडद मिश्रण तयार होते.',
        usageGuide: 'बेसल डोस म्हणून आणि बागायत पिकांसाठी वापरा.',
        preparationSteps:
            'कच्चा माल वर्गीकृत करून खनिज पूरक टप्प्याटप्प्याने घाला.',
        layeringProcess: 'कार्बन थर, नत्र थर, खनिज थर, अॅक्टिव्हेटर.',
        materials: const [
          {
            'name': 'सुकी पाने',
            'category': 'Carbon source',
            'quantity': 16.0,
            'unit': 'kg',
          },
          {
            'name': 'गोबर',
            'category': 'Nitrogen source',
            'quantity': 11.0,
            'unit': 'kg',
          },
          {
            'name': 'राख आणि माती',
            'category': 'Mineral additive',
            'quantity': 4.0,
            'unit': 'kg',
          },
        ],
      ),
    ];

    final seeds = <RecipeSeed>[];
    for (var index = 0; index < blueprints.length; index++) {
      final blueprint = blueprints[index];
      final variantCount = index < 12 ? 5 : 4;

      for (var variantIndex = 0; variantIndex < variantCount; variantIndex++) {
        final variantLabel = variantLabels[variantIndex];
        final materials = <Map<String, dynamic>>[
          for (final material
              in blueprint['materials'] as List<Map<String, dynamic>>)
            {
              'material_name': material['name'],
              'material_category': material['category'],
              'quantity':
                  (material['quantity'] as double) + variantIndex.toDouble(),
              'unit': material['unit'],
            },
        ];

        seeds.add(
          RecipeSeed(
            recipe: {
              'recipe_name': '${blueprint['name']} - $variantLabel',
              'category': blueprint['category'],
              'suitable_for': blueprint['suitable_for'],
              'description':
                  '${blueprint['description']} ही $variantLabel आवृत्ती स्थानिक उपलब्धतेनुसार समायोजित केली आहे.',
              'preparation_steps':
                  '${blueprint['preparation_steps']} शेवटी ओलावा आणि वायुवहन तपासून नोंद घ्या.',
              'layering_process': blueprint['layering_process'],
              'moisture_guidance': blueprint['moisture_guidance'],
              'turning_interval': blueprint['turning_interval'],
              'total_days':
                  (blueprint['total_days'] as int) +
                  dayAdjustments[variantIndex],
              'expected_yield_percent':
                  (blueprint['yield'] as double) +
                  yieldAdjustments[variantIndex],
              'precautions': blueprint['precautions'],
              'ready_signs': blueprint['ready_signs'],
              'usage_guide': blueprint['usage_guide'],
            },
            materials: materials,
          ),
        );
      }
    }

    return seeds.take(108).toList();
  }

  static List<CompostBatch> demoBatches() {
    final today = DateTime.now();
    return [
      CompostBatch(
        batchName: 'घरगुती डेमो बॅच',
        recipeId: 1,
        compostType: 'Aerobic Compost',
        method: 'Drum',
        startDate: today.subtract(const Duration(days: 12)),
        location: 'पुणे - घरगुती टेरेस',
        currentPhase: 'Active Heating',
        moistureLevel: 'Balanced',
        estimatedReadyDate: today.add(const Duration(days: 28)),
        notes: 'स्वयंपाकघर कचरा आणि सुकी पाने यांचे नियंत्रित मिश्रण.',
        expectedDuration: 40,
        turningFrequency: 'दर ४ दिवसांनी',
        estimatedFinalOutput: 11.0,
      ),
      CompostBatch(
        batchName: 'शेत वर्मी बेड बॅच',
        recipeId: 16,
        compostType: 'Vermicompost',
        method: 'Vermi Bed',
        startDate: today.subtract(const Duration(days: 36)),
        location: 'सातारा - रोपवाटिका विभाग',
        currentPhase: 'Curing / Maturing',
        moistureLevel: 'Balanced',
        estimatedReadyDate: today.add(const Duration(days: 16)),
        notes: 'पूर्व-कंपोस्ट बेसवर गांडुळांसह नियंत्रित मुरवणी सुरू.',
        expectedDuration: 52,
        turningFrequency: 'वरचे थर हलके सैल करा',
        estimatedFinalOutput: 14.0,
      ),
      CompostBatch(
        batchName: 'तयार शेत कंपोस्ट बॅच',
        recipeId: 5,
        compostType: 'Farm Compost',
        method: 'Pit',
        startDate: today.subtract(const Duration(days: 68)),
        location: 'कोल्हापूर - ऊस शेत',
        currentPhase: 'Ready Compost',
        moistureLevel: 'Low',
        estimatedReadyDate: today.subtract(const Duration(days: 2)),
        notes: 'ऊस पाचट, गोबर आणि जीवाणू द्रावणावर आधारित पूर्ण बॅच.',
        expectedDuration: 65,
        turningFrequency: 'प्रत्येक ७ दिवसांनी',
        estimatedFinalOutput: 18.0,
      ),
    ];
  }

  static List<BatchMaterial> demoBatchMaterials(int batchId) {
    switch (batchId) {
      case 1:
        return const [
          BatchMaterial(
            batchId: 1,
            materialName: 'स्वयंपाकघर कचरा',
            category: 'Nitrogen source',
            quantity: 18,
            unit: 'kg',
            moistureType: 'Wet',
            role: 'Heat Source',
          ),
          BatchMaterial(
            batchId: 1,
            materialName: 'सुकी पाने',
            category: 'Carbon source',
            quantity: 14,
            unit: 'kg',
            moistureType: 'Dry',
            role: 'Structure',
          ),
          BatchMaterial(
            batchId: 1,
            materialName: 'गोमूत्र द्रावण',
            category: 'Activator',
            quantity: 2,
            unit: 'liter',
            moistureType: 'Balanced',
            role: 'Microbial Booster',
          ),
        ];
      case 2:
        return const [
          BatchMaterial(
            batchId: 2,
            materialName: 'अर्धविघटित बेस',
            category: 'Nitrogen source',
            quantity: 20,
            unit: 'kg',
            moistureType: 'Balanced',
            role: 'Heat Source',
          ),
          BatchMaterial(
            batchId: 2,
            materialName: 'चिरलेली पाने',
            category: 'Carbon source',
            quantity: 12,
            unit: 'kg',
            moistureType: 'Dry',
            role: 'Structure',
          ),
          BatchMaterial(
            batchId: 2,
            materialName: 'पाणी धुकी',
            category: 'Moisture source',
            quantity: 3,
            unit: 'liter',
            moistureType: 'Balanced',
            role: 'Moisture Balance',
          ),
        ];
      default:
        return const [
          BatchMaterial(
            batchId: 3,
            materialName: 'ऊस पाचट',
            category: 'Carbon source',
            quantity: 30,
            unit: 'kg',
            moistureType: 'Dry',
            role: 'Structure',
          ),
          BatchMaterial(
            batchId: 3,
            materialName: 'गायीचे शेण',
            category: 'Nitrogen source',
            quantity: 12,
            unit: 'kg',
            moistureType: 'Balanced',
            role: 'Heat Source',
          ),
          BatchMaterial(
            batchId: 3,
            materialName: 'गुळ द्रावण',
            category: 'Activator',
            quantity: 3,
            unit: 'liter',
            moistureType: 'Balanced',
            role: 'Microbial Booster',
          ),
        ];
    }
  }

  static List<BatchPhase> buildInitialPhases({
    required int batchId,
    required DateTime startDate,
    required int totalDays,
    String currentPhase = 'Raw Material Collection',
  }) {
    const ratio = [4, 3, 4, 5, 10, 8, 5, 5, 10, 4];
    final totalRatio = ratio.reduce((sum, value) => sum + value);
    final currentPhaseIndex = AppConstants.phaseKeys.indexOf(currentPhase);
    final phases = <BatchPhase>[];
    var runningDate = startDate;

    for (var i = 0; i < AppConstants.phaseKeys.length; i++) {
      final phaseName = AppConstants.phaseKeys[i];
      final expectedDays = ((totalDays * ratio[i]) / totalRatio).round().clamp(
        2,
        14,
      );
      final isCurrent = i == currentPhaseIndex;
      final isCompleted = i < currentPhaseIndex;
      final phaseStart = runningDate;
      final phaseEnd = isCompleted
          ? runningDate.add(Duration(days: expectedDays))
          : null;
      phases.add(
        BatchPhase(
          batchId: batchId,
          phaseName: phaseName,
          phaseStartDate: phaseStart,
          phaseEndDate: phaseEnd,
          expectedDays: expectedDays,
          status: isCompleted
              ? 'Completed'
              : (isCurrent ? 'In Progress' : 'Pending'),
          recommendedAction: _recommendedActionForPhase(phaseName),
          notes: isCurrent
              ? 'सध्याचा टप्पा सुरू आहे आणि निरीक्षण सुरू आहे.'
              : 'टप्पा नियोजनानुसार नोंदवलेला आहे.',
        ),
      );
      runningDate = runningDate.add(Duration(days: expectedDays));
    }

    return phases;
  }

  static List<ReminderItem> buildDefaultReminders({
    required int batchId,
    required DateTime startDate,
    required int totalDays,
  }) {
    return [
      ReminderItem(
        batchId: batchId,
        title: 'Turn compost pile',
        reminderDate: startDate.add(const Duration(days: 4)),
        type: 'turning',
        status: 'pending',
      ),
      ReminderItem(
        batchId: batchId,
        title: 'Watering check',
        reminderDate: startDate.add(const Duration(days: 3)),
        type: 'watering',
        status: 'pending',
      ),
      ReminderItem(
        batchId: batchId,
        title: 'Moisture check',
        reminderDate: startDate.add(const Duration(days: 5)),
        type: 'moisture',
        status: 'pending',
      ),
      ReminderItem(
        batchId: batchId,
        title: 'Phase change review',
        reminderDate: startDate.add(const Duration(days: 8)),
        type: 'phase_change',
        status: 'pending',
      ),
      ReminderItem(
        batchId: batchId,
        title: 'Ready compost alert',
        reminderDate: startDate.add(Duration(days: totalDays)),
        type: 'ready_alert',
        status: 'pending',
      ),
    ];
  }

  static String defaultMoistureTypeForCategory(String category) {
    switch (category) {
      case 'Carbon source':
        return 'Dry';
      case 'Moisture source':
        return 'Wet';
      default:
        return 'Balanced';
    }
  }

  static String defaultRoleForCategory(String category) {
    switch (category) {
      case 'Carbon source':
        return 'Structure';
      case 'Nitrogen source':
        return 'Heat Source';
      case 'Activator':
        return 'Microbial Booster';
      case 'Moisture source':
        return 'Moisture Balance';
      case 'Bulking agent':
        return 'Air Space';
      case 'Mineral additive':
        return 'Mineral Support';
      default:
        return 'Structure';
    }
  }

  static String _recommendedActionForPhase(String phaseName) {
    switch (phaseName) {
      case 'Raw Material Collection':
        return 'कार्बन आणि नत्र स्रोत वेगळे नोंदवा.';
      case 'Segregation':
        return 'प्लास्टिक, काच, धातू यांचे पूर्ण विलगीकरण करा.';
      case 'Mixing and Layering':
        return 'समान कार्बन-नत्र थर तयार करा.';
      case 'Fresh Loading':
        return 'ताजे साहित्य समतोल प्रमाणात भरा.';
      case 'Active Heating':
        return 'उष्णता आणि वास तपासा.';
      case 'Turning / Aeration':
        return 'थर उलटा आणि हवा खेळती ठेवा.';
      case 'Moisture Adjustment':
        return 'पाणी किंवा कोरडे साहित्य संतुलित करा.';
      case 'Cooling':
        return 'तापमान कमी होत असल्याची खात्री करा.';
      case 'Curing / Maturing':
        return 'मुरवणी शांतपणे पूर्ण होऊ द्या.';
      case 'Ready Compost':
        return 'चाळणी, वजन आणि गुणवत्ता नोंद करा.';
      default:
        return 'नियमित निरीक्षण करा.';
    }
  }

  static Map<String, dynamic> _recipeBlueprint({
    required String name,
    required String category,
    required String suitableFor,
    required String description,
    required int totalDays,
    required double yield,
    required String moistureGuidance,
    required String turningInterval,
    required String precautions,
    required String readySigns,
    required String usageGuide,
    required String preparationSteps,
    required String layeringProcess,
    required List<Map<String, dynamic>> materials,
  }) {
    return {
      'name': name,
      'category': category,
      'suitable_for': suitableFor,
      'description': description,
      'total_days': totalDays,
      'yield': yield,
      'moisture_guidance': moistureGuidance,
      'turning_interval': turningInterval,
      'precautions': precautions,
      'ready_signs': readySigns,
      'usage_guide': usageGuide,
      'preparation_steps': preparationSteps,
      'layering_process': layeringProcess,
      'materials': materials,
    };
  }
}
