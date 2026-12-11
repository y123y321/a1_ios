
#import "QYCLA_TitleOfNobilityDetailVC.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_YZETitleOfNobilityRuleCell.h"
#import "WHC_AutoLayout.h"

#import "QYCLA_XZKnighthoodUpView.h"
#import "LEEAlert.h"
#import "QYCLA_SVGPas.h"

@interface QYCLA_TitleOfNobilityDetailVC ()<UICollectionViewDelegate,UICollectionViewDataSource>
@property (nonatomic, strong) UICollectionView *qyParm_groupCollection;
@property (nonatomic, strong) UIView *qyParm_collectionHeaderView;


@property (nonatomic, strong) SVGAPlayer *qyParm_nobilityImg;
@property (nonatomic, strong) UIImageView *qyParm_userImg;
@property (nonatomic, strong) UILabel *qyParm_userLab;
@property (nonatomic, strong) UILabel *qyParm_nobility_level_progress_BgLab;
@property (nonatomic, strong) UILabel *qyParm_nobility_level_left;
@property (nonatomic, strong) UILabel *qyParm_nobility_level_right;
@property (nonatomic, strong) UILabel *qyParm_nobility_progress_top;
@property (nonatomic, strong) UILabel *qyParm_nobility_progress_circular;

@property (nonatomic,strong) UIImageView *svgaBgImgView;
@property (nonatomic, strong) UILabel *qyParm_nobility_promptLab;



@property (nonatomic, strong) UILabel *qyParm_nobility_level_privilege_title;


@property(nonatomic, strong) UIView *bottomBg;
@property(nonatomic, assign) CGFloat headHeight;
@end

@implementation QYCLA_TitleOfNobilityDetailVC

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupView];
        

}


- (void)setupView {
        
    
    UIScrollView *scrollView = [UIScrollView new];
    scrollView.tag = 888;
    [self.view addSubview:scrollView];
    [scrollView whc_AutoSize:0 top:0 right:0 bottom:0];
    scrollView.contentSize = self.view.size;
    

    [scrollView addSubview:self.bottomBg];
    self.bottomBg.whc_TopSpace(kScaleWidth(300)).whc_LeftSpace(0).whc_Width(kWidth);
    
    [scrollView addSubview:self.qyParm_groupCollection];
    self.qyParm_groupCollection.scrollEnabled = false;
    self.qyParm_groupCollection.whc_LeftSpace(0).whc_TopSpace(0).whc_Width(kWidth);

    
}




- (void)setQyParm_userNobilityModel:(YZETitleOfNobilityMainModel *)qyParm_userNobilityModel{
    _qyParm_userNobilityModel = qyParm_userNobilityModel;

    NSInteger line  = ceil(self.dataModel.rule.count / 3.0);
    CGFloat height = kScaleWidth(420);
    if ([self.qyParm_userNobilityModel.current_nobility_level intValue] > [self.dataModel.nobility_level intValue]) {
        height = kScaleWidth(340);
    }else{
        if (![self.dataModel.title_show_status isEqualToString:kHMD("top")]) {

            height = kScaleWidth(400);
        }
    }
    self.headHeight = height;
    CGFloat heg = height + line *kScaleWidth(95) + kScaleWidth(20);
    self.qyParm_groupCollection.whc_Height(heg);

    self.bottomBg.whc_Height(line *kScaleWidth(105) + kScaleWidth(20));

    
    UIScrollView *scrVeie = [self.view viewWithTag:888];
    scrVeie.contentSize = CGSizeMake(kWidth, heg);
}


-(UIView *)bottomBg{
    if (!_bottomBg) {
        UIView *view1 = [UIView new];
        
        UIImageView *img1 = [UIImageView qyFunc_markImageByName:kHMD("titile_notity_top")];

        
        UIImageView *img2 = [[UIImageView alloc]initWithImage:[kIMAGEMake(kHMD("titile_notity_bottom_bg")) qyFunc_defaultCapInsetsResizableImage]];
        [view1 addSubview:img1];
        [view1 addSubview:img2];

        img1.whc_Size(kScaleWidth(359), kScaleWidth(25)).whc_CenterX(0).whc_TopSpace(0);
        img2.whc_CenterX(0).whc_TopSpaceToView(0, img1).whc_BottomSpace(0).whc_Width(kScaleWidth(359));
        
        _bottomBg = view1;
    }
    return _bottomBg;
}



- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout referenceSizeForHeaderInSection:(NSInteger)section {
    CGFloat height = self.headHeight;
    self.bottomBg.whc_TopSpace(height-kScaleWidth(46));
    return CGSizeMake(kWidth,height);
}
- (UICollectionReusableView *)collectionView:(UICollectionView *)collectionView
           viewForSupplementaryElementOfKind:(NSString *)kind
                                 atIndexPath:(NSIndexPath *)indexPath {
    if ([kind isEqual:UICollectionElementKindSectionHeader]) {
        UICollectionReusableView *qyParm_headView = [collectionView dequeueReusableSupplementaryViewOfKind:kind withReuseIdentifier:kHMD("UICollectionReusableViewID") forIndexPath:indexPath];

        if ([qyParm_headView viewWithTag:111]==nil) {
            [qyParm_headView addSubview:self.qyParm_collectionHeaderView];
            self.qyParm_collectionHeaderView.tag = 111;
            
            [self.qyParm_collectionHeaderView whc_AutoSize:0 top:0 right:0 bottom:0];
            YZETitleOfNobilityMainModel *qyParm_userNobilityModel = self.qyParm_userNobilityModel;
            [self.qyParm_userLab setText:qyParm_userNobilityModel.user_nickname];
            [self.qyParm_userImg qyFunc_setImageWithUrl:qyParm_userNobilityModel.user_avatar];
            
            [self.qyParm_nobility_level_left setText:self.dataModel.progress_left_nobility_name];
            [self.qyParm_nobility_level_right setText:self.dataModel.progress_right_nobility_name];
            
            
            if (self.dataModel.nobility_show_img.isNotBlank){
                [self.svgaBgImgView qyFunc_setImageWithUrl:self.dataModel.nobility_show_img];
            }else{
                [KKPSVG parseUrl:self.dataModel.nobility_svga completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
                    self.qyParm_nobilityImg.videoItem = videoItem;
                    [self.qyParm_nobilityImg startAnimation];
                }];
            }
           
            NSMutableAttributedString *attr = [QYCLA_YZEGlobalTool qyFunc_markString:[NSString stringWithFormat:@"%@\n我的财富值：",qyParm_userNobilityModel.user_nickname] color:kTitleColor999 font:kGlobelRegularFont(14)];
            [attr appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:qyParm_userNobilityModel.user_rich_exp color:kColor(0xCCB284) font:kGlobelRegularFont(14)]];
            attr.yy_lineSpacing = kScaleWidth(3);
            [self.qyParm_userLab setAttributedText:attr];
            
            [self.qyParm_nobility_level_privilege_title setText:[NSString stringWithFormat:@" 等级特权（%ld/%ld）",(long)self.dataModel.activity_rule_number,(long)self.dataModel.all_rule_number]];
            
            
            float right = [self.dataModel.progress_right_level_exp floatValue];
            float left = [self.dataModel.progress_left_level_exp floatValue];
            
            float user = [qyParm_userNobilityModel.user_rich_exp floatValue];

            if ([qyParm_userNobilityModel.current_nobility_level intValue] > [self.dataModel.nobility_level intValue]) {
                self.qyParm_nobility_promptLab.hidden = true;
                self.qyParm_nobility_progress_top.hidden = true;
                self.qyParm_nobility_level_progress_BgLab.whc_LeftSpace(- kWidth).whc_Width(0);
                self.qyParm_nobility_level_progress_BgLab.hidden = true;
            }else{
                NSMutableAttributedString *promptAttr;
                if ([self.dataModel.title_show_status isEqualToString:kHMD("normal")]) {

                    promptAttr = [QYCLA_YZEGlobalTool qyFunc_markString:self.dataModel.title_prefix color:kTitleColor999 font:kGlobelRegularFont(12)];
                    [promptAttr appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:self.dataModel.title_rich_exp color:kColor(0xCCB284) font:kGlobelRegularFont(12)]];
                }else if ([self.dataModel.title_show_status isEqualToString:kHMD("top")]){

                    promptAttr = [QYCLA_YZEGlobalTool qyFunc_markString:self.dataModel.top_word color:kTitleColor999 font:kGlobelRegularFont(12)];
                    [promptAttr appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:kstrForMat(@"\n", self.dataModel.top_subtitle) color:kColor(0xCCB284) font:kGlobelRegularFont(12)]];




                    promptAttr.yy_lineSpacing = 6;
                    promptAttr.yy_alignment = NSTextAlignmentCenter;
                }else if ([self.dataModel.title_show_status isEqualToString:kHMD("invalid")]){

                    promptAttr = [QYCLA_YZEGlobalTool qyFunc_markString:self.dataModel.invalid_word color:kColor(0xCCB284) font:kGlobelRegularFont(12)];
                    
                    [self.qyParm_nobility_progress_top setBackgroundColor:kColor(0xA0A0A0)];
                    [self.qyParm_nobility_progress_circular setBackgroundColor:kColor(0xA0A0A0)];
                }
                [self.qyParm_nobility_promptLab setAttributedText:promptAttr];

                float qyParm_radio = (user-left)/(right-left);
                if (qyParm_radio > 1) {
                    qyParm_radio = 1;
                }
                self.qyParm_nobility_progress_top.whc_Width(kScaleWidth(258) * qyParm_radio);
            }
        }
        return qyParm_headView;
    }
    return nil;
}


- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView{
    return 1;
}
- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section{
    return self.dataModel.rule.count;
}
- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath{
    QYCLA_YZETitleOfNobilityRuleCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("FIVEFIVECLAS_YZETitleOfNobilityRuleCell") forIndexPath:indexPath];


    YZETitleOfNobilityIconModel *model = self.dataModel.rule[indexPath.row];
    [cell.qyParm_ruleImg qyFunc_setImageWithUrl:model.show_img];
    cell.qyParm_titleLab.text = model.nobility_rule_name;
    if ([model.show_flg isEqualToString:@"Y"]) {

        cell.qyParm_titleLab.textColor = kColor(0xCCB284);
    }else{
        cell.qyParm_titleLab.textColor = [kColor(0xCCB284) colorWithAlphaComponent:0.45];
    }

    return cell;
}


- (UICollectionView *)qyParm_groupCollection{
    if (!_qyParm_groupCollection) {
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc]init];
        layout.minimumLineSpacing = 0;
        layout.minimumInteritemSpacing = 0;
        layout.sectionInset = UIEdgeInsetsMake(0, 0, 0, 0);
        layout.itemSize = CGSizeMake(kWidth/3.0, kScaleWidth(95));
        UICollectionView *collection = [[UICollectionView alloc]initWithFrame:CGRectMake(0, 0, kWidth, kHeight -kNavigationBarHeight ) collectionViewLayout:layout];
        collection.showsHorizontalScrollIndicator = NO;
        collection.showsVerticalScrollIndicator = NO;
        collection.backgroundColor = [UIColor clearColor];
        [collection registerNib:[UINib nibWithNibName:resid bundle:nil] forCellWithReuseIdentifier:kHMD("FIVEFIVECLAS_YZETitleOfNobilityRuleCell")];


        [collection registerClass:[UICollectionReusableView class] forSupplementaryViewOfKind:UICollectionElementKindSectionHeader withReuseIdentifier:kHMD("UICollectionReusableViewID")];

        collection.delegate = self;
        collection.dataSource = self;
        
        
        _qyParm_groupCollection = collection;
    }
    return _qyParm_groupCollection;
}

- (UIView *)qyParm_collectionHeaderView{
    if (!_qyParm_collectionHeaderView) {
        UIView *qyParm_footView = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kWidth, kScaleWidth(300))];
        [qyParm_footView setBackgroundColor:[UIColor clearColor]];
        
        UIImageView *img = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("titile_notity_top_bg_light"))];
            
        [qyParm_footView addSubview:img];

        SVGAPlayer *qyParm_nobilityImg = [SVGAPlayer new];
        
        
        qyParm_nobilityImg.contentMode = UIViewContentModeScaleAspectFit;
        [qyParm_footView addSubview:qyParm_nobilityImg];
        qyParm_nobilityImg.whc_Size(kScaleWidth(375), kScaleWidth(250)).whc_TopSpace(-kScaleWidth(25)).whc_CenterX(0);
        
        self.qyParm_nobilityImg = qyParm_nobilityImg;
        
        
        self.svgaBgImgView  = [[UIImageView alloc] init];
        self.svgaBgImgView.contentMode = UIViewContentModeScaleAspectFit;
        [qyParm_footView addSubview:self.svgaBgImgView];
        [self.svgaBgImgView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.center.mas_equalTo(self.qyParm_nobilityImg);
            make.width.mas_equalTo(200);
            make.height.mas_equalTo(200);
        }];
        
        img.whc_Size(kScaleWidth(200), kScaleWidth(200)).whc_CenterToView(CGPointZero, qyParm_nobilityImg);
        [img.layer addAnimation:[QYCLA_YZEGlobalTool qyFunc_backRoteAnimation] forKey:@""];


        UIView *qyParm_bgView = [[UIView alloc] init];
        [qyParm_bgView setBackgroundColor:kColor(0x332C23)];
        qyParm_bgView.layer.cornerRadius = kScaleWidth(6);
        [qyParm_footView addSubview:qyParm_bgView];
        qyParm_bgView.whc_Width(kScaleWidth(323)).whc_Height(kScaleWidth(65)).whc_CenterX(0).whc_TopSpaceToView(-kScaleWidth(15), qyParm_nobilityImg);
        
        UIImageView *qyParm_userImg = [UIImageView new];
        [qyParm_bgView addSubview:qyParm_userImg];
        qyParm_userImg.whc_Size(kScaleWidth(44), kScaleWidth(44)).whc_LeftSpace(kMargin15).whc_CenterY(0);
        qyParm_userImg.layer.masksToBounds = true;
        qyParm_userImg.layer.cornerRadius = kScaleWidth(22);
        self.qyParm_userImg = qyParm_userImg;
            
        
        UILabel *qyParm_userLab = [UILabel new];
        qyParm_userLab.numberOfLines = 0;
        [qyParm_bgView addSubview:qyParm_userLab];
        qyParm_userLab.whc_LeftSpaceToView(kMargin15, qyParm_userImg).whc_HeightEqualView(qyParm_userImg).whc_CenterY(0);

        self.qyParm_userLab = qyParm_userLab;
        
        
        UILabel *progressBgLab = [UILabel new];
        [progressBgLab setBackgroundColor:kColor(0x4A4A4A)];
        progressBgLab.layer.masksToBounds = true;
        progressBgLab.layer.cornerRadius = 3;

        [qyParm_footView addSubview:progressBgLab];
        progressBgLab.whc_Size(kScaleWidth(258), 6).whc_CenterX(0).whc_TopSpaceToView(24, qyParm_bgView);
        self.qyParm_nobility_level_progress_BgLab = progressBgLab;
        
        UILabel *levelLeftLab = [UILabel new];
        levelLeftLab.font = kGlobelRegularFont(12);
        levelLeftLab.textColor = kTitleColor999;
        levelLeftLab.textAlignment = NSTextAlignmentCenter;
        [qyParm_footView addSubview:levelLeftLab];
        levelLeftLab.whc_LeftSpace(kMargin15).whc_CenterYToView(0, progressBgLab).whc_RightSpaceToView(0, progressBgLab);
        
        self.qyParm_nobility_level_left = levelLeftLab;

        
        UILabel *levelRightLab = [UILabel new];
        levelRightLab.font = kGlobelRegularFont(12);
        levelRightLab.textColor = kTitleColor999;
        levelRightLab.textAlignment = NSTextAlignmentCenter;
        [qyParm_footView addSubview:levelRightLab];
        levelRightLab.whc_RightSpace(kMargin15).whc_CenterYToView(0, progressBgLab).whc_LeftSpaceToView(0, progressBgLab);
        
        self.qyParm_nobility_level_right = levelRightLab;
        
        
        UILabel *qyParm_nobility_promptLab = [UILabel new];
        qyParm_nobility_promptLab.numberOfLines = 0;
        [qyParm_footView addSubview:qyParm_nobility_promptLab];
        qyParm_nobility_promptLab.whc_CenterX(0).whc_TopSpaceToView(15, progressBgLab).whc_HeightAuto();

        self.qyParm_nobility_promptLab = qyParm_nobility_promptLab;

        
        
        UILabel *qyParm_lineLab = [UILabel new];
        [qyParm_lineLab setBackgroundColor:kRGBColor(0xffffff, 0)];
        [qyParm_footView addSubview:qyParm_lineLab];
        qyParm_lineLab.whc_LeftSpace(0).whc_RightSpace(0).whc_Height(1).whc_BottomSpace(kScaleWidth(50));
        
        
        UILabel *qyParm_nobility_level_privilege_title = [UILabel new];
        qyParm_nobility_level_privilege_title.font = kGlobelRegularFont(14);
        qyParm_nobility_level_privilege_title.textColor = kColor(0x584938);
        qyParm_nobility_level_privilege_title.textAlignment = NSTextAlignmentCenter;
        [qyParm_footView addSubview:qyParm_nobility_level_privilege_title];
        qyParm_nobility_level_privilege_title.whc_CenterX(0).whc_TopSpaceToView(0, qyParm_lineLab).whc_Height(kScaleWidth(32));
        self.qyParm_nobility_level_privilege_title = qyParm_nobility_level_privilege_title;
        
        
        
        UILabel *qyParm_nobility_progress_top = [UILabel new];
        [qyParm_nobility_progress_top setBackgroundColor:kColor(0xCCB284)];
        qyParm_nobility_progress_top.layer.masksToBounds = true;
        qyParm_nobility_progress_top.layer.cornerRadius = 3;

        [qyParm_footView addSubview:qyParm_nobility_progress_top];
        qyParm_nobility_progress_top.whc_LeadingSpaceEqualViewOffset(progressBgLab, 0).whc_Height(6).whc_CenterYToView(0, progressBgLab).whc_Width(1);
        self.qyParm_nobility_progress_top = qyParm_nobility_progress_top;
        
        UILabel *qyParm_nobility_progress_circular = [UILabel new];
        [qyParm_nobility_progress_circular setBackgroundColor:kColor(0xCCB284)];
        qyParm_nobility_progress_circular.layer.masksToBounds = true;
        qyParm_nobility_progress_circular.layer.cornerRadius = 5;
        
        [qyParm_footView addSubview:qyParm_nobility_progress_circular];
        qyParm_nobility_progress_circular.whc_LeftSpaceToView(-3, qyParm_nobility_progress_top).whc_Size(10, 10).whc_CenterYToView(0, qyParm_nobility_progress_top);
        self.qyParm_nobility_progress_circular = qyParm_nobility_progress_circular;
        
        
        _qyParm_collectionHeaderView = qyParm_footView;
    }
    return _qyParm_collectionHeaderView;
}


    


- (void)setDataModel:(YZETitleOfNobilityDetailModel *)dataModel{
    _dataModel = dataModel;
}


- (UIView *)listView{
    return self.view;
}





@end
