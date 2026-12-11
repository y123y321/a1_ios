//
//  HomePageHeadView.m
//  QYPUCT
//
//  Created by panda on 4/7/2025.
//  Copyright © 2025 xuegao. All rights reserved.
//

#import "HomePageHeadView.h"
#import "QYCLA_XZMainFansListVC.h"
#import "QYCLA_HNMyZoneBaseController.h"
#import "QYCLA_WSLWaterFlowLayout.h"
#import "HomePageSkillCell.h"
#import "QYCLA_MessagePrivateChatDetailController.h"


@interface HomePageHeadView ()<UICollectionViewDelegate,UICollectionViewDataSource,WSLWaterFlowLayoutDelegate>
@property (nonatomic,strong) UILabel *qyParm_signatureLab;
@property (nonatomic,weak) UIButton *qyParm_followButton;
@property (nonatomic,weak) UIButton *qyParm_fansButton;
@property (nonatomic,weak) UIButton *qyParm_dynamicButton;

@property (nonatomic,strong) UILabel *ageLab;
@property (nonatomic,strong) UILabel *jobLab;
@property (nonatomic,strong) UILabel *cityLab;
@property (nonatomic,strong) UILabel *starLab;

@property (nonatomic,strong) UICollectionView *collectionView;
@property (nonatomic, strong) UIView *skillView;
@property (nonatomic,strong) NSArray *dataArray;

@end
@implementation HomePageHeadView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = UIColor.clearColor;
        [self initView];
    }
    return self;
}

-(void)initView{
    UIImageView *nameImg=  [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"name_bg"]];
    [self addSubview:nameImg];
    
    
    self.qyParm_signatureLab = [[UILabel alloc] init];
    self.qyParm_signatureLab.textColor = kColor(0x333333);
    self.qyParm_signatureLab.font = kGlobelRegularFont(14);
    self.qyParm_signatureLab.numberOfLines = 0;
    self.qyParm_signatureLab.textAlignment = NSTextAlignmentLeft;
    [self addSubview:self.qyParm_signatureLab];
    [self.qyParm_signatureLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(16));
        make.right.offset(-kScaleWidth(16));
        make.top.offset(kScaleWidth(16));
        make.height.offset(kScaleWidth(34));
    }];
 

    [nameImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.qyParm_signatureLab);
        make.top.equalTo(self.qyParm_signatureLab).offset(-kScaleWidth(6));
        make.width.offset(kScaleWidth(25));
        make.height.offset(kScaleWidth(16));
    }];
    
    UIView *qyParm_functionView = [[UIView alloc] init];
    [self addSubview:qyParm_functionView];
    [qyParm_functionView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.qyParm_signatureLab.mas_bottom).offset(kScaleWidth(12));
        make.left.offset(0);
        make.right.offset(0);
        make.height.offset(kScaleWidth(55));
    }];
    
    
    //关注 粉丝 动态 收藏
    UIColor *defaultColor = kTitleColor222;
    UIButton *qyParm_followButton = [UIButton newBtnByPram:defaultColor font:kGlobelSemiboldFont(15) title:@""];
    qyParm_followButton.tag = 100;
    qyParm_followButton.titleLabel.numberOfLines = 0;
    [qyParm_followButton addTarget:self action:@selector(buttonClick:) forControlEvents:UIControlEventTouchUpInside];
    [qyParm_functionView addSubview:qyParm_followButton];
    self.qyParm_followButton = qyParm_followButton;
    
    UIButton *qyParm_fansButton = [UIButton newBtnByPram:defaultColor font:kGlobelSemiboldFont(15) title:@""];
    qyParm_fansButton.tag = 101;
    qyParm_fansButton.titleLabel.numberOfLines = 0;
    [qyParm_fansButton addTarget:self action:@selector(buttonClick:) forControlEvents:UIControlEventTouchUpInside];
    [qyParm_functionView addSubview:qyParm_fansButton];
    self.qyParm_fansButton = qyParm_fansButton;
    
    UIButton *qyParm_dynamicButton = [UIButton newBtnByPram:defaultColor font:kGlobelSemiboldFont(15) title:@""];
    qyParm_dynamicButton.tag = 101;
    qyParm_dynamicButton.titleLabel.numberOfLines = 0;
    [qyParm_dynamicButton addTarget:self action:@selector(buttonClick:) forControlEvents:UIControlEventTouchUpInside];
    [qyParm_functionView addSubview:qyParm_dynamicButton];
    self.qyParm_dynamicButton = qyParm_dynamicButton;
    
    
    [qyParm_functionView.subviews mas_distributeViewsAlongAxis:(MASAxisTypeHorizontal) withFixedSpacing:kScaleWidth(8) leadSpacing:kScaleWidth(16) tailSpacing:kScaleWidth(100)];
    [qyParm_functionView.subviews mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.offset(kScaleWidth(55));
        make.centerY.equalTo(qyParm_functionView);
    }];
    
    qyParm_followButton.backgroundColor = kWhiteColor;
    qyParm_fansButton.backgroundColor = kWhiteColor;
    qyParm_dynamicButton.backgroundColor = kWhiteColor;
    kCornerViewBorderRadius(qyParm_followButton, kScaleWidth(13), 0, UIColor.clearColor);
    kCornerViewBorderRadius(qyParm_fansButton, kScaleWidth(13), 0, UIColor.clearColor);
    kCornerViewBorderRadius(qyParm_dynamicButton, kScaleWidth(13), 0, UIColor.clearColor);
    
    
    UIView *personView = [[UIView alloc] init];
    personView.backgroundColor = kWhiteColor;
    [self addSubview:personView];
    [personView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(16));
        make.right.offset(-kScaleWidth(16));
        make.top.equalTo(qyParm_functionView.mas_bottom).offset(kScaleWidth(12));
        make.height.offset(kScaleWidth(102));
    }];
    
    kCornerViewBorderRadius(personView, kScaleWidth(12), 0, UIColor.clearColor);
    
    UILabel *personLab = [[UILabel alloc] init];
    personLab.text = @"个人信息";
    personLab.font = kGlobelMediumFont(15);
    personLab.textColor = kColor(0x4C4C4C);
    [personView addSubview:personLab];
    [personLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(12));
        make.top.offset(kScaleWidth(8));
        make.height.offset(kScaleWidth(24));
    }];
    
    UILabel *ageLabTitle = [[UILabel alloc] init];
    ageLabTitle.text = @"年龄:";
    ageLabTitle.font = kGlobelRegularFont(13);
    ageLabTitle.textColor = kColor(0x858585);
    [personView addSubview:ageLabTitle];
    [ageLabTitle mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(12));
        make.top.equalTo(personLab.mas_bottom).offset(kScaleWidth(8));
        make.height.offset(kScaleWidth(20));
        make.width.offset(kScaleWidth(40));
    }];
    
    self.ageLab = [[UILabel alloc] init];
    self.ageLab.text = @"";
    self.ageLab.font = kGlobelRegularFont(13);
    self.ageLab.textColor = kColor(0x4C4C4C);
    [personView addSubview:self.ageLab];
    [self.ageLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(ageLabTitle.mas_right).offset(kScaleWidth(8));
        make.centerY.equalTo(ageLabTitle);
    }];
    
    UILabel *jobTitle = [[UILabel alloc] init];
    jobTitle.text = @"音色:";
    jobTitle.font = kGlobelRegularFont(13);
    jobTitle.textColor = kColor(0x858585);
    [personView addSubview:jobTitle];
    [jobTitle mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.offset(kScaleWidth(20));
        make.centerY.equalTo(ageLabTitle);
        make.height.offset(kScaleWidth(20));
        make.width.offset(kScaleWidth(40));
    }];
    
    self.jobLab = [[UILabel alloc] init];
    self.jobLab.text = @"";
    self.jobLab.font = kGlobelRegularFont(13);
    self.jobLab.textColor = kColor(0x4C4C4C);
    [personView addSubview:self.jobLab];
    [self.jobLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(jobTitle.mas_right).offset(kScaleWidth(8));
        make.centerY.equalTo(jobTitle);
    }];
    
    
    UILabel *cityTitle = [[UILabel alloc] init];
    cityTitle.text = @"城市:";
    cityTitle.font = kGlobelRegularFont(13);
    cityTitle.textColor = kColor(0x858585);
    [personView addSubview:cityTitle];
    [cityTitle mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(12));
        make.top.equalTo(ageLabTitle.mas_bottom).offset(kScaleWidth(8));
        make.height.offset(kScaleWidth(20));
        make.width.offset(kScaleWidth(40));
    }];
    
    
    self.cityLab = [[UILabel alloc] init];
    self.cityLab.text = @"";
    self.cityLab.font = kGlobelRegularFont(13);
    self.cityLab.textColor = kColor(0x4C4C4C);
    [personView addSubview:self.cityLab];
    [self.cityLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(cityTitle.mas_right).offset(kScaleWidth(8));
        make.centerY.equalTo(cityTitle);
    }];
    
    
    UILabel *startTitle = [[UILabel alloc] init];
    startTitle.text = @"星座:";
    startTitle.font = kGlobelRegularFont(13);
    startTitle.textColor = kColor(0x858585);
    [personView addSubview:startTitle];
    [startTitle mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.offset(kScaleWidth(20));
        make.centerY.equalTo(cityTitle);
        make.height.offset(kScaleWidth(20));
        make.width.offset(kScaleWidth(40));
    }];
    
    self.starLab = [[UILabel alloc] init];
    self.starLab.text = @"";
    self.starLab.font = kGlobelRegularFont(13);
    self.starLab.textColor = kColor(0x4C4C4C);
    [personView addSubview:self.starLab];
    [self.starLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(startTitle.mas_right).offset(kScaleWidth(8));
        make.centerY.equalTo(startTitle);
    }];
    
    
    self.skillView = [[UIView alloc] init];
    self.skillView.backgroundColor = kWhiteColor;
    [self addSubview:self.skillView];
    [self.skillView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(personView.mas_bottom).offset(kScaleWidth(12));
        make.left.right.equalTo(personView);
        make.height.offset(0);
    }];
    
    kCornerViewBorderRadius(self.skillView, kScaleWidth(12), 0, UIColor.clearColor);

    UILabel *skillTitle = [[UILabel alloc] init];
    skillTitle.text = @"达人技能";
    skillTitle.font = kGlobelMediumFont(15);
    skillTitle.textColor = kColor(0x4C4C4C);
    [self.skillView addSubview:skillTitle];
    [skillTitle mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(12));
        make.top.offset(kScaleWidth(8));
        make.height.offset(kScaleWidth(24));
    }];
    
    [self.skillView addSubview:self.collectionView];
    [self.collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(skillTitle.mas_bottom).offset(kScaleWidth(8));
        make.left.offset(kScaleWidth(10));
        make.right.offset(-kScaleWidth(0));
        make.bottom.offset(-kScaleWidth(12));
    }];
    
    
    UILabel *dynamicTitle = [[UILabel alloc] init];
    dynamicTitle.text = @"Ta的动态";
    dynamicTitle.font = kGlobelMediumFont(15);
    dynamicTitle.textColor = kColor(0x4C4C4C);
    [self addSubview:dynamicTitle];
    [dynamicTitle mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(16));
        make.top.equalTo(self.skillView.mas_bottom).offset(kScaleWidth(12));
        make.height.offset(kScaleWidth(20));
    }];
    
    
}
-(void)setQyParm_baseModel:(QYCLA_HomePageBaseModel *)qyParm_baseModel
{
    _qyParm_baseModel = qyParm_baseModel;
    if (qyParm_baseModel == nil) {
        return;;
    }
    
    if (qyParm_baseModel.user_intro.isNotBlank) {
        self.qyParm_signatureLab.text = [NSString stringWithFormat:@"%@",qyParm_baseModel.user_intro];
    }else{
        self.qyParm_signatureLab.text = @"这个人很懒，什么都没有留下~";
    }
    
    
    
    [self qyFunc_setButtonArributedWithButton:self.qyParm_dynamicButton totalString:@"动态\n" rangeString:qyParm_baseModel.user_posts_total];
    [self qyFunc_setButtonArributedWithButton:self.qyParm_followButton totalString:@"关注\n" rangeString:qyParm_baseModel.user_follow_total];
    [self qyFunc_setButtonArributedWithButton:self.qyParm_fansButton totalString:@"粉丝\n" rangeString:qyParm_baseModel.user_fans_total];
 
    
    
    if ([NSString isBlankString:qyParm_baseModel.user_birth]) {
        self.ageLab.text = @"保密";
    }else{
        self.ageLab.text = [qyParm_baseModel.user_birth qyFunc_returnAgeWithUserBirth];
    }
        
    if ([NSString isBlankString:qyParm_baseModel.user_sound_type]) {
        self.jobLab.text = @"保密";
    }else{
        self.jobLab.text = qyParm_baseModel.user_sound_type;
    }
    
    if ([NSString isBlankString:qyParm_baseModel.user_city]) {
        self.cityLab.text = @"保密";
    }else{
        self.cityLab.text = qyParm_baseModel.user_city;
    }
    
    if ([NSString isBlankString:qyParm_baseModel.user_city]) {
        self.starLab.text = @"保密";
    }else{
        self.starLab.text = [qyParm_baseModel.user_birth qyFunc_returnZodicWithBirthDay];
    }
    
    if ([self.qyParm_baseModel.exists_technician_flg isEqualToString:@"Y"] && self.qyParm_baseModel.technician_list.count > 0) {
        CGFloat height = kScaleWidth(120)*self.qyParm_baseModel.technician_list.count/2 + kScaleWidth(54);

        [self.skillView mas_updateConstraints:^(MASConstraintMaker *make) {
            make.height.offset(height);
        }];
        self.dataArray = [[NSArray alloc] initWithArray:self.qyParm_baseModel.technician_list];
        [self.collectionView reloadData];
    }
    
    
}


- (void)qyFunc_setButtonArributedWithButton:(UIButton *)button totalString:(NSString *)totalString rangeString:(NSString *)rangeString {
    
    NSMutableAttributedString *title = [[NSMutableAttributedString alloc] initWithString:totalString attributes:@{NSFontAttributeName : kGlobelRegularFont(10), NSForegroundColorAttributeName : kColor(0x9294AB)}];
    
    NSAttributedString *time = [[NSAttributedString alloc] initWithString:rangeString attributes:@{NSFontAttributeName : kGlobelRegularFont(13), NSForegroundColorAttributeName : kTitleColor222}];
    [title appendAttributedString:time];
    
    NSMutableParagraphStyle *paraStyle = [[NSMutableParagraphStyle alloc] init];
    paraStyle.lineSpacing = kScaleWidth(2);
    paraStyle.alignment = NSTextAlignmentLeft;
    [title addAttributes:@{NSParagraphStyleAttributeName:paraStyle} range:NSMakeRange(0, title.length)];
    [button setAttributedTitle:title forState:UIControlStateNormal];
    button.contentHorizontalAlignment = UIControlContentHorizontalAlignmentLeft;
    [button setTitleEdgeInsets:UIEdgeInsetsMake(0, kScaleWidth(8), 0, 0)];
}


-(void)buttonClick:(UIButton *)sender{
    
    UIViewController *defaultVC;
    if (sender.tag == 100) {
        QYCLA_HNMyZoneBaseController *qyParm_dynamic = [[QYCLA_HNMyZoneBaseController alloc] init];
        defaultVC = qyParm_dynamic;
    }else if (sender.tag == 101){
        QYCLA_XZMainFansListVC *qyParm_follow = [[QYCLA_XZMainFansListVC alloc] init];
        qyParm_follow.qyParm_vcType = XZMainFansListVCTypeConcern;
        defaultVC = qyParm_follow;
    }else{
        QYCLA_XZMainFansListVC *qyParm_follow = [[QYCLA_XZMainFansListVC alloc] init];
        qyParm_follow.qyParm_vcType = XZMainFansListVCTypeFans;
        defaultVC = qyParm_follow;
    }
    [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:defaultVC animated:true];
    
}

-(UICollectionView *)collectionView{
    if (!_collectionView) {
        QYCLA_WSLWaterFlowLayout *layout = [[QYCLA_WSLWaterFlowLayout alloc] init];
        layout.delegate = self;
        layout.qyParm_flowLayoutStyle = WSLWaterFlowVerticalEqualHeight;
        _collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
        _collectionView.dataSource = self;
        _collectionView.delegate = self;
        _collectionView.scrollEnabled = false;
        _collectionView.showsHorizontalScrollIndicator = NO;
        [_collectionView registerClass:[HomePageSkillCell class] forCellWithReuseIdentifier:@"HomePageSkillCell"];
        _collectionView.backgroundColor = [UIColor clearColor];
    }
    return _collectionView;
}
- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1 ;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    HomePageSkillCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"HomePageSkillCell" forIndexPath:indexPath];
    cell.model = [self.dataArray ls_objectAtIndex:indexPath.row];
    return cell;
}
- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    
    kWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:@"user/call/strangerMsg" pamameters:@{@"toUserId":self.qyParm_baseModel.user_id} qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *data = [responseObject valueForKey:@"d"];
        NSString *result = [NSString stringWithFormat:@"%@",data[@"result"]];
        NSString *msg = [NSString stringWithFormat:@"%@",responseObject[@"m"]];

        if ([result isEqualToString:@"1"]) {
            
            QYCLA_MessagePrivateChatDetailController *qyParm_chat = nil;
            for (UIViewController *vc in [QYCLA_YZEGlobalTool getCurrentUIVC].navigationController.viewControllers) {
                if ([vc isKindOfClass:[QYCLA_MessagePrivateChatDetailController class]]) {
                    QYCLA_MessagePrivateChatDetailController *chat1 = (QYCLA_MessagePrivateChatDetailController *)vc;
                    if ([chat1.user_id isEqualToString:weakSelf.qyParm_baseModel.user_id]) {
                        qyParm_chat = chat1;
                        break;
                    }
                }
            }
            if (qyParm_chat) {
                [[QYCLA_YZEGlobalTool getCurrentUIVC].navigationController popToViewController:qyParm_chat animated:YES];
            } else {
                [QYCLA_YZEGlobalTool qyFunc_pushPrivateChat:weakSelf.qyParm_baseModel.user_id];
            }
        }else{
            [Toast showTipsViewWithString:msg];
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {

    } showLoading:true];
    
    
   
}

- (CGSize)waterFlowLayout:(QYCLA_WSLWaterFlowLayout *)waterFlowLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath{
    
    return CGSizeMake(kScaleWidth(150), kScaleWidth(90));
}

-(CGFloat)columnMarginInWaterFlowLayout:(QYCLA_WSLWaterFlowLayout *)waterFlowLayout{
    return kScaleWidth(7);
}
- (CGFloat)rowMarginInWaterFlowLayout:(QYCLA_WSLWaterFlowLayout *)waterFlowLayout{
    return kScaleWidth(7);
}

@end
