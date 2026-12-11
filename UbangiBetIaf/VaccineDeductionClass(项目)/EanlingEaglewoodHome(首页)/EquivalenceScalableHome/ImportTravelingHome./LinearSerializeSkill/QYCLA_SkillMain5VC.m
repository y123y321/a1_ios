
#import "QYCLA_SkillMain5VC.h"
#import "JXCategoryTitleView.h"
#import "JXCategoryView.h"
#import "QYCLA_SkillSubVC.h"
#import "GHDropMenuModel.h"
#import "QYCLA_GHDropMenu.h"

#import "WHome3ViewModel.h"
#import "WSkillHomeModel.h"
#import "WHC_AutoLayout.h"

#import "QYCLA_CustomButton.h"
#import "QYCLA_AllSkillVC.h"
#import "QYCLA_SkillSharingHomeModel.h"

@interface QYCLA_SkillMain5VC ()<JXCategoryViewDelegate, JXCategoryListContainerViewDelegate,GHDropMenuDelegate,JXCategoryListContentViewDelegate>



@property (nonatomic, strong) JXCategoryListContainerView *qyParm_listContainerView;
@property (nonatomic, strong) JXCategoryTitleImageView *qyParm_categoryView;


@property (nonatomic, strong) NSMutableArray *dataSourceArray;

@property(nonatomic, strong) NSArray *qyParm_levelArr;
@property (nonatomic, strong) QYCLA_GHDropMenu *qyParm_dropMenu;
@property (nonatomic, strong) GHDropMenuModel *configuration;


@property (nonatomic, copy) NSString *qyParm_level_category;
@property (nonatomic, copy) NSString *qyParm_gender_category;
@property (nonatomic, copy) NSString *qyParm_other_parm;

@end

@implementation QYCLA_SkillMain5VC{
    CGFloat _topSpace ;
}

- (UIView *)listView{
    return self.view;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    
    _topSpace = kScaleWidth(8);
    
    self.view.backgroundColor = kWhiteColor;


    
    [self setupView];
    [self getPriceData];
    [self getCategoryData];
}


- (void)setupView {
    
    [self.view addSubview:self.qyParm_categoryView];
    self.qyParm_categoryView.whc_LeftSpace(0).whc_TopSpace(_topSpace).whc_Height(kScaleWidth(80)).whc_RightSpace(0);
    [self.view addSubview:self.qyParm_listContainerView];
    self.qyParm_categoryView.listContainer = self.qyParm_listContainerView;

    
    UIView *rightView = [UIView new];
    rightView.backgroundColor = kWhiteColor;
    [self.view addSubview:rightView];
    rightView.whc_RightSpace(0).whc_Width(kScaleWidth(52+16 + 2)).whc_Height(kScaleWidth(84)).whc_TopSpace(_topSpace);
    
    UIImageView *bgaLEiMG = [[UIImageView alloc]initWithImage:[UIImage imageWithGradualChangingColor:^(QQGradualChangingColor *graColor) {
        graColor.type = QQGradualChangeTypeLeftToRight;
        graColor.fromColor = kRGBColor(0xffffff, 0);
        graColor.toColor = kWhiteColor;
    } size:CGSizeMake(kScaleWidth(20 - 2), kScaleWidth(84)) cornerRadius:QQRadiusZero]];
    [self.view addSubview:bgaLEiMG];
    bgaLEiMG.whc_RightSpaceToView(0, rightView).whc_CenterYToView(0, rightView);
    
    
    
    QYCLA_CustomButton *allBtn = [QYCLA_CustomButton new];
    [allBtn setTitleColor:kTitleColor666 forState:UIControlStateNormal];
    [allBtn.titleLabel setFont:kGlobelRegularFont(12)];
    [allBtn setTitle:@"全部" forState:UIControlStateNormal];
    [allBtn setImage:[kIMAGEMake(kHMD("skill_All")) imageByResizeToSize:CGSizeMake(kScaleWidth(52), kScaleWidth(52))] forState:UIControlStateNormal];

    allBtn.qyParm_customType = YZECustomTypeTitleBottomImageTopTop;
    allBtn.margin = kScaleWidth(8);
    [self.view addSubview:allBtn];
    [allBtn addTarget:self action:@selector(touchAll) forControlEvents:UIControlEventTouchUpInside];
    
    allBtn.whc_Size(kScaleWidth(84), kScaleWidth(84)).whc_RightSpace(0).whc_CenterYToView(0, rightView);
    
    UIView *topview = [UIView new];
    [self.view addSubview:topview];
    topview.whc_LeftSpace(0).whc_RightSpace(0).whc_Height(49).whc_TopSpaceToView(0, rightView);
    MJWeakSelf
    UIButton *but = [[UIButton alloc]initWithFrame:CGRectMake(0, 0, kScaleWidth(80), 49)];
    [but.titleLabel setFont:kGlobelRegularFont(12)];
    [but setTitle:@"智能排序" forState:UIControlStateNormal];
    [but setTitleColor:kTitleColor222 forState:UIControlStateSelected];
    [but setTitleColor:kTitleColor999 forState:UIControlStateNormal];
    [topview addSubview:but];
    [but setBackgroundColor:[UIColor whiteColor]];
    but.selected = true;
    [but addBlockForControlEvents:UIControlEventTouchUpInside block:^(UIButton *sender) {
        if (sender.selected) {
            [weakSelf viewToTop];
        }else{
            sender.selected = true;
            [weakSelf setLevelData];
            weakSelf.qyParm_gender_category = @"";

            weakSelf.qyParm_level_category = @"";

            weakSelf.qyParm_other_parm = @"";

            [weakSelf reloadSecVCData];
        }
    }];
    but.tag = 8889999;

    [topview addSubview:self.qyParm_dropMenu];

    
    self.qyParm_listContainerView.whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(0).whc_TopSpaceToView(0, topview);
}

- (void)touchAll {
    QYCLA_AllSkillVC *vc = [QYCLA_AllSkillVC new];
    vc.qyParm_isFullScreen = true;
    vc.titleName = @"全部技能";
    [self.navigationController pushViewController:vc animated:true];
    
    MJWeakSelf
    [vc setClickCellBlock:^(NSString * _Nonnull skillID) {
        for (WSkillHomeCategoryModel *mode in self.dataSourceArray) {
            mode.isSelect = false;
        }
        NSInteger index = 0;
        for (NSInteger i = 0; i < self.dataSourceArray.count; i++) {
            WSkillHomeCategoryModel *mode = self.dataSourceArray[i];
            if ([skillID isEqualToString:mode.skill_id]) {
                mode.isSelect = true;
                index = i;
                break;
            }
        }
        weakSelf.skill_id = skillID;
        [weakSelf.qyParm_categoryView selectItemAtIndex:index];
    }];
}

- (void)getCategoryData {
    [[RequestManager shareInstance]qyFunc_requestWithPath:qyParm_MCOTechnicianSkillAll pamameters:@{@"category":@"default"} qySucHandler:^(id  _Nonnull responseObject) {

        NSDictionary *d = [responseObject valueForKey:@"d"];

        NSArray *arr = [NSArray yy_modelArrayWithClass:[WSkillHomeCategoryModel class] json:[[d valueForKey:@"list"] yy_modelToJSONString]];

        
        NSInteger seleindex = 0;
        if (arr.count > 0) {
            if (!self.skill_id.isNotBlank) {
                WSkillHomeCategoryModel *mode = arr[0];
                mode.isSelect = true;
                self.skill_id = mode.skill_id;
            }else{
                for (int i = 0; i<arr.count; i++) {
                    WSkillHomeCategoryModel *mode = arr[i];
                    if ([mode.skill_id isEqualToString:self.skill_id]) {
                        seleindex = i;
                        break;;
                    }
                }
            }
        }
        self.dataSourceArray = [NSMutableArray arrayWithArray:arr];
        
        NSMutableArray *arrrr = [NSMutableArray array];
        NSMutableArray *imgaRR = [NSMutableArray array];
        NSMutableArray *imgaRR2 = [NSMutableArray array];
        for (WSkillHomeCategoryModel *model in arr) {
            [arrrr addObject:model.skill_name];
            [imgaRR addObject:[NSURL URLWithString:model.skill_detail_img]];
            [imgaRR2 addObject:@(JXCategoryTitleImageType_TopImage)];
        }
        self.qyParm_categoryView.defaultSelectedIndex = seleindex;
        self.qyParm_categoryView.titles = arrrr;
        self.qyParm_categoryView.imageURLs = imgaRR;
        self.qyParm_categoryView.imageTypes = imgaRR2;
        [self.qyParm_categoryView reloadData];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}

- (void)getPriceData {
    kWeakObj(self);
    [WHome3ViewModel getPriceDataSuccessHandler:^(id  _Nonnull result) {
        kStrongObj(self);
        NSArray *list = [NSArray yy_modelArrayWithClass:[YZESkillSharingCategoryFilterCondition class] json:[[[result valueForKey:@"d"] valueForKey:@"list"] yy_modelToJSONString]];

        self.qyParm_levelArr = list;
        [self setLevelData];
    }];
}
- (void)setLevelData {
    GHDropMenuModel *configuration = [[GHDropMenuModel alloc]init];
    configuration.recordSeleted = YES;
    configuration.titles = [self creaDropMenuData];
    
    self.configuration = configuration;
    [self.qyParm_dropMenu setConfiguration:self.configuration];
}


- (QYCLA_GHDropMenu *)qyParm_dropMenu{
    if (!_qyParm_dropMenu) {

        GHDropMenuModel *configuration = [[GHDropMenuModel alloc]init];
        configuration.recordSeleted = YES;
        configuration.titles = [self creaDropMenuData];
        self.configuration = configuration;
        
        MJWeakSelf
        QYCLA_GHDropMenu *qyParm_dropMenu = [QYCLA_GHDropMenu creatDropMenuWithConfiguration:configuration frame:CGRectMake(kScaleWidth(80), 0,kWidth-kScaleWidth(80), 49) qyParm_dropMenuTitleBlock:^(GHDropMenuModel * _Nonnull qyParm_dropMenuModel) {
        } qyParm_dropMenuTagArrayBlock:^(NSArray * _Nonnull tagArray) {
        } :^{
            
            [weakSelf.qyParm_dropMenu setTableY:kScaleWidth(84  + 8)+49 + kNavigationBarHeight];
            UIButton *but = [weakSelf.view viewWithTag:8889999];
            but.selected = false;
        }];
        qyParm_dropMenu.cellHeight = 48;
        qyParm_dropMenu.delegate = self;
        qyParm_dropMenu.qyParm_durationTime = 0.2;
        _qyParm_dropMenu = qyParm_dropMenu;
    }
    return _qyParm_dropMenu;;
}





- (void)qyParm_dropMenu:(QYCLA_GHDropMenu *)qyParm_dropMenu dropMenuTitleModel:(GHDropMenuModel *)dropMenuTitleModel{
    if (qyParm_dropMenu.currentIndex == 0) {
        self.qyParm_level_category = dropMenuTitleModel.parameter;
    }else if (qyParm_dropMenu.currentIndex == 1){
        self.qyParm_gender_category = dropMenuTitleModel.parameter;
    }else if (qyParm_dropMenu.currentIndex == 2){
        self.qyParm_other_parm = dropMenuTitleModel.parameter;
    }
    [self reloadSecVCData];
}

- (void)reloadSecVCData {
    for (QYCLA_SkillSubVC *vc in self.qyParm_listContainerView.validListDict.allValues) {
        vc.qyParm_level_category = self.qyParm_level_category;
        vc.qyParm_gender_category = self.qyParm_gender_category;
        vc.qyParm_other_parm = self.qyParm_other_parm;
    }
    QYCLA_SkillSubVC *vc = [self.qyParm_listContainerView.validListDict objectForKey:@(self.qyParm_categoryView.selectedIndex)];
    [vc qyFunc_getData];
}

- (void)qyParm_dropMenu:(QYCLA_GHDropMenu *)qyParm_dropMenu qyParm_dropMenuModel:(GHDropMenuModel *)qyParm_dropMenuModel index:(NSInteger)index{
    kLog(@"%@-----%ld",qyParm_dropMenuModel.title,(long)index);
}
- (void)qyParm_dropMenu:(QYCLA_GHDropMenu *)qyParm_dropMenu tagArray:(NSArray *)tagArray{
}


- (NSArray *)creaDropMenuData {


    NSMutableArray *dataArray1 = [NSMutableArray array];
    for (NSInteger index = 0 ; index < self.qyParm_levelArr.count; index++) {
        YZESkillSharingCategoryFilterCondition *modle = self.qyParm_levelArr[index];
        
        GHDropMenuModel *qyParm_dropMenuModel = [[GHDropMenuModel alloc]init];
        qyParm_dropMenuModel.title = [NSString stringWithFormat:@"Lv%@%@",modle.technician_level_level,modle.technician_level_name];
        qyParm_dropMenuModel.parameter = modle.technician_level_level;
        
        qyParm_dropMenuModel.optionSeletedColor = kTitleColor222;
        qyParm_dropMenuModel.optionNormalColor = kTitleColor999;



        [dataArray1 addObject:qyParm_dropMenuModel];
    }
    GHDropMenuModel *qyParm_dropMenuModel = [[GHDropMenuModel alloc]init];
    qyParm_dropMenuModel.title = @"不限";
    qyParm_dropMenuModel.parameter = @"0";



    qyParm_dropMenuModel.cellSeleted = true;
    qyParm_dropMenuModel.optionSeletedColor = kTitleColor222;
    qyParm_dropMenuModel.optionNormalColor = kTitleColor999;
    [dataArray1 addObject:qyParm_dropMenuModel];


    NSArray *line2 = @[@"只看男生",@"只看女生",@"不限"];
    NSArray *line2p = @[kMale,kFemale,@""];




    NSMutableArray *dataArray2 = [NSMutableArray array];
    for (NSInteger index = 0 ; index < line2.count; index++) {
        GHDropMenuModel *qyParm_dropMenuModel = [[GHDropMenuModel alloc]init];
        qyParm_dropMenuModel.title = [line2 by_ObjectAtIndex:index];
        qyParm_dropMenuModel.parameter = [line2p by_ObjectAtIndex:index];
        if (index == 2)
            qyParm_dropMenuModel.cellSeleted = true;
        qyParm_dropMenuModel.optionSeletedColor = kTitleColor222;
        qyParm_dropMenuModel.optionNormalColor = kTitleColor999;

        [dataArray2 addObject:qyParm_dropMenuModel];
    }

    NSArray *line23 = @[@"只看在线",@"5分钟响应",@"不限"];
    NSArray *line23p = @[kHMD("online"),kHMD("five_response"),kHMD("all")];




    NSMutableArray *dataArray23 = [NSMutableArray array];
    for (NSInteger index = 0 ; index < line23.count; index++) {
        GHDropMenuModel *qyParm_dropMenuModel = [[GHDropMenuModel alloc]init];
        qyParm_dropMenuModel.title = [line23 by_ObjectAtIndex:index];
        qyParm_dropMenuModel.parameter = [line23p by_ObjectAtIndex:index];
        if (index == 2)
            qyParm_dropMenuModel.cellSeleted = true;
        
        qyParm_dropMenuModel.optionSeletedColor = kTitleColor222;
        qyParm_dropMenuModel.optionNormalColor = kTitleColor999;

        [dataArray23 addObject:qyParm_dropMenuModel];
    }



    NSMutableArray *titlesArray = [NSMutableArray array];
    NSArray *types = @[
                       @(GHDropMenuTypeTitle),
                       @(GHDropMenuTypeTitle),
                       @(GHDropMenuTypeTitle)
                       ];



    NSArray *titles = @[@"等级",@"性别",@"其他"];

    for (NSInteger index = 0 ; index < titles.count; index++) {
        GHDropMenuModel *qyParm_dropMenuModel = [[GHDropMenuModel alloc]init];
        qyParm_dropMenuModel.title = titles[index];
        qyParm_dropMenuModel.titleFont = kGlobelRegularFont(10);
        NSNumber *typeNum = types[index];
        qyParm_dropMenuModel.dropMenuType = typeNum.integerValue;
        if (index == 0) {
            qyParm_dropMenuModel.dataArray = dataArray1;
        } else if (index == 1) {
            qyParm_dropMenuModel.dataArray = dataArray2;
        } else if (index == 2) {
            qyParm_dropMenuModel.dataArray = dataArray23;
        }
        qyParm_dropMenuModel.identifier = index;
        [titlesArray addObject:qyParm_dropMenuModel];
    }
    
    for (GHDropMenuModel *model  in titlesArray) {
        model.titleSeletedImageName = kHMD("menu_title_seleted");


        model.titleNormalImageName = kHMD("menu_title_normal");


        model.titleFont = kGlobelRegularFont(12);
        model.titleSeletedColor = kTitleColor222;
        model.titleNormalColor = kTitleColor999;
        model.optionFont = kGlobelRegularFont(12);
        model.optionSeletedColor = kTitleColor222;
        model.optionNormalColor = kTitleColor999;
    }

    
    return titlesArray;
}



- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index{
    QYCLA_SkillSubVC *vc = [QYCLA_SkillSubVC new];
    
    
    vc.qyParm_level_category = self.qyParm_level_category;
    vc.qyParm_gender_category = self.qyParm_gender_category;
    vc.qyParm_other_parm = self.qyParm_other_parm;
    
    
    WSkillHomeCategoryModel *mode = self.dataSourceArray[index];
    vc.skill_id = mode.skill_id;

    return vc;
}

- (NSInteger)numberOfListsInlistContainerView:(JXCategoryListContainerView *)listContainerView{
    return self.dataSourceArray.count;
}


- (JXCategoryListContainerView *)qyParm_listContainerView {
    if (_qyParm_listContainerView == nil) {
        _qyParm_listContainerView = [[JXCategoryListContainerView alloc] initWithType:JXCategoryListContainerType_ScrollView delegate:self];
    }
    return _qyParm_listContainerView;
}


- (JXCategoryTitleImageView *)qyParm_categoryView {

    if (!_qyParm_categoryView) {
        _qyParm_categoryView = [[JXCategoryTitleImageView alloc] initWithFrame:CGRectMake(0, 0, kWidth, 44)];
        _qyParm_categoryView.delegate = self;

        _qyParm_categoryView.averageCellSpacingEnabled = false;
        _qyParm_categoryView.cellWidthIncrement = 0;
        _qyParm_categoryView.cellSpacing = kScaleWidth(24);
        _qyParm_categoryView.contentEdgeInsetLeft = kMargin16;
        _qyParm_categoryView.contentEdgeInsetRight = kScaleWidth(89);
        
        _qyParm_categoryView.titleColorGradientEnabled = YES;


        _qyParm_categoryView.titleSelectedColor = kTitleColor222;
        _qyParm_categoryView.titleColor = kTitleColor666;
        _qyParm_categoryView.titleSelectedFont = kGlobelMediumFont(12);
        _qyParm_categoryView.titleFont = kGlobelRegularFont(12);

        _qyParm_categoryView.imageSize = CGSizeMake(kScaleWidth(52), kScaleWidth(52));
        _qyParm_categoryView.titleImageSpacing = kScaleWidth(8);
        [_qyParm_categoryView setLoadImageCallback:^(UIImageView *imageView, NSURL *imageURL) {
            imageView.layer.cornerRadius = kScaleWidth(12);
            imageView.layer.masksToBounds = true;
            [imageView sd_setImageWithURL:imageURL];
        }];
    }
    return _qyParm_categoryView;
}

- (void)viewToTop {
    
    UIViewController *category = [self.qyParm_listContainerView.validListDict objectForKey:@(self.qyParm_categoryView.selectedIndex)];
    [category performSelector:@selector(viewToTop)];
}


@end
