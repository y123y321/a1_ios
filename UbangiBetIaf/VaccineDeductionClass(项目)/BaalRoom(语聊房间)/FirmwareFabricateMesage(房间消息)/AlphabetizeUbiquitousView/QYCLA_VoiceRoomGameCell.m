
#import "QYCLA_VoiceRoomGameCell.h"
#import "QYCLA_XZLevelLabelView.h"
#import "QYCLA_FansTeamLevelView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_BubbleView.h"
#import "QYCLA_YZEUIKit.h"
#import "HistoryCollectionViewFlowLayout.h"


@implementation YZEGameImageCell
- (id)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if(self){
        
        [self setupViews];
        [self defaultLayout];
    }
    return self;
}

- (void)setupViews
{
    self.imageView = [[UIImageView alloc] init];
    self.imageView.contentMode = UIViewContentModeScaleAspectFit;
    [self addSubview:self.imageView];
}

- (void)defaultLayout
{
    CGSize size = self.frame.size;
    self.imageView.frame = CGRectMake(0, 0, size.width, size.height);
}

- (void)setData:(NSString *)data type:(NSString *)type
{
    
    NSString *name = @"";
    if ([type isEqualToString:@"drawlot"]) {
        name = [NSString stringWithFormat:@"drawlot/drawlot%@",data];
    }else if ([type isEqualToString:@"dice"]){
        name = [NSString stringWithFormat:@"drawlot/dice%@",data];
    }else if ([type isEqualToString:@"finger"]){
        name = [NSString stringWithFormat:@"drawlot/finger%@",data];
    }
   
    self.imageView.image = [UIImage imageNamed:TUIKitFace(name)];
    [self defaultLayout];
}
@end


@interface QYCLA_VoiceRoomGameCell ()<SDWebImageManagerDelegate,UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout>
@property (nonatomic, weak) UIImageView *qyParm_nUserImageView;
@property (nonatomic, weak) QYCLA_BUserImageView *qyParm_avatarImageView;
@property (nonatomic, weak) UIImageView *qyParm_medalImageView;
@property (nonatomic, weak) UIImageView *qyParm_roleLabel;
@property (nonatomic, weak) UIImageView *qyParm_richImageView;
@property (nonatomic, weak) UILabel *qyParm_nicknameLabel;

@property (nonatomic, strong) QYCLA_XZLevelLabelView *qyParm_levelView;
@property (nonatomic, weak) YYLabel *qyParm_contentLabel;
@property (nonatomic, weak) UIView *qyParm_bubbleView;
@property (nonatomic, strong) QYCLA_VoiceRoomGameLayout *layout;

@property (nonatomic, strong) QYCLA_FansTeamLevelView *qyParm_fansTeamLevelView;

@property (nonatomic, weak) QYCLA_BubbleView *qyParm_chbubbleView;

@property (nonatomic, strong) SDAnimatedImageView *gifImageView;
@property (nonatomic, strong) NSMutableArray *gameDataArray;
@property (nonatomic,strong) UICollectionView *collectionView;
@end

static NSString *const reuseId = @"QYCLA_VoiceRoomGameCell";
@implementation QYCLA_VoiceRoomGameCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    QYCLA_VoiceRoomGameCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    if (!cell) {
        cell = [[QYCLA_VoiceRoomGameCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    return cell;
}

- (void)qyFunc_tap {
    QYCLA_VoiceRoomMessageChatModel *model = (QYCLA_VoiceRoomMessageChatModel *)self.layout.model;
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"user_id"] = model.fUser.user_id;
    [QYCLA_MGJRouter openURL:qyParm_MCORoomViewCardRouter withUserInfo:[parameters copy] completion:nil];
    [QYCLA_MGJRouter openURL:@"open://TeamCard" withUserInfo:[parameters copy] completion:nil];
}

- (void)qyFunc_setUpCell {
    
    QYCLA_BUserImageView *qyParm_avatarImageView = [[QYCLA_BUserImageView alloc] init];
    qyParm_avatarImageView.contentMode = UIViewContentModeScaleAspectFill;
    [self.contentView addSubview:qyParm_avatarImageView];
    self.qyParm_avatarImageView = qyParm_avatarImageView;
    qyParm_avatarImageView.userInteractionEnabled = true;
    [qyParm_avatarImageView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_tap)]];

    
    UILabel *qyParm_nicknameLabel = [[UILabel alloc] init];
    qyParm_nicknameLabel.font = NICKNAME_FONT;
    [self.contentView addSubview:qyParm_nicknameLabel];
    self.qyParm_nicknameLabel = qyParm_nicknameLabel;
    
    
    QYCLA_BubbleView *qyParm_bubble2View = [[QYCLA_BubbleView alloc] init];
    [self.contentView addSubview:qyParm_bubble2View];
    self.qyParm_chbubbleView = qyParm_bubble2View;
    qyParm_bubble2View.isRoom = true;

    UIView *qyParm_bubbleView = [[UIView alloc] init];
    
    [self.contentView addSubview:qyParm_bubbleView];
    self.qyParm_bubbleView = qyParm_bubbleView;
    
    YYLabel *qyParm_contentLabel = [[YYLabel alloc] init];
    [qyParm_bubbleView addSubview:qyParm_contentLabel];
    self.qyParm_contentLabel = qyParm_contentLabel;
    
    QYCLA_XZLevelLabelView *leveleView = [[QYCLA_XZLevelLabelView alloc] init];
    [self.contentView addSubview:leveleView];
    self.qyParm_levelView = leveleView;
    
    QYCLA_FansTeamLevelView *leveleView2 = [[QYCLA_FansTeamLevelView alloc] init];
    [self.contentView addSubview:leveleView2];
    self.qyParm_fansTeamLevelView = leveleView2;
    leveleView2.whc_LeftSpaceToView(3, leveleView).whc_CenterYToView(0, leveleView);
    leveleView2.hidden = true;
    
    SDAnimatedImage *image = [SDAnimatedImage imageWithContentsOfFile:TUIKitFace(@"drawlot/drawlot.gif")];
    self.gifImageView = [[SDAnimatedImageView alloc] initWithImage:image];
    [self.contentView addSubview:self.gifImageView];
    
    //监测动画结束
    kWeakSelf
    [RACObserve(self.gifImageView, currentFrameIndex) subscribeNext:^(id _Nullable x) {
//        NSLog(@"currentFrameIndex === %@",x);
//        NSLog(@"totalFrameCount === %ld", self.gifImageView.player.totalFrameCount);
        if ([x integerValue] !=0 && [x integerValue] == self.gifImageView.player.totalFrameCount-1) {
            AsyncRunInMain(^{
                QYCLA_VoiceRoomMessageChatModel *model = (QYCLA_VoiceRoomMessageChatModel *)weakSelf.layout.model;
                model.isStop = true;
                [weakSelf.layout qyFunc_layoutWithModel:model];
                [weakSelf qyFunc_setCellDataWithLayout:weakSelf.layout];
            });
        }
    }];
    self.collectionView.hidden = true;
}




- (void)qyFunc_setCellDataWithLayout:(QYCLA_VoiceRoomGameLayout *)layout {
    self.layout = layout;
    
    QYCLA_VoiceRoomMessageChatModel *model = (QYCLA_VoiceRoomMessageChatModel *)layout.model;
    
    self.qyParm_nicknameLabel.text = layout.nickname;
    if ([model.fUser.is_last_month_super_user isEqualToString:@"Y"]) {
        self.qyParm_nicknameLabel.textColor = kColor(0xFFFF47);
        self.qyParm_chbubbleView.hidden = false;
        self.qyParm_bubbleView.backgroundColor = [UIColor clearColor];
        
        QYCLA_VipConfigModel *mode = KLocalUserDefault.vipModel;
        if (!self.qyParm_chbubbleView.qyParm_gifModel) {
            [self.qyParm_chbubbleView qyFunc_setViewDataWithBubbleId:@"" bubbleUrl:mode.bubble_info.user_bubble_source qyParm_gifModel:mode.bubble_info.user_bubble_gif_list];;
        }
    }else{
        self.qyParm_nicknameLabel.textColor = kRGBColor(0xFFFFFF, 0.8);
        self.qyParm_chbubbleView.hidden = true;
        self.qyParm_bubbleView.backgroundColor = kRGBColor(0x000000, 0.16);
    }
    self.qyParm_nUserImageView.hidden = ![model.fUser.user_show_new isEqualToString:@"Y"];
    self.qyParm_levelView.qyParm_user_agent_category = model.fUser.user_agent_category;
    if (model.fUser.fans_group_user_level.isNotBlank && ![model.fUser.fans_group_user_level isEqualToString:@"0"] ) {

        [self.qyParm_levelView setLevle:model.fUser.user_rich_level qyParm_user_charm_level:model.fUser.user_charm_level KnighthoodUrl:model.fUser.user_nobility_source qyParm_userNum:model.fUser.user_number role:model.user_role_flg medal:model.user_radio_guard_top_flg qyParm_isNew:model.fUser.user_show_new titleUrl:@""];

        self.qyParm_fansTeamLevelView.hidden = false;
        self.qyParm_fansTeamLevelView.groupName = model.fUser.fans_group_name;
        [self.qyParm_fansTeamLevelView userSetLevel:model.fUser.fans_group_user_level];
    }else{
        self.qyParm_fansTeamLevelView.hidden = true;
        [self.qyParm_levelView setLevle:model.fUser.user_rich_level qyParm_user_charm_level:model.fUser.user_charm_level KnighthoodUrl:model.fUser.user_nobility_source qyParm_userNum:model.fUser.user_number role:model.user_role_flg medal:model.user_radio_guard_top_flg qyParm_isNew:model.fUser.user_show_new titleUrl:model.fUser.user_title_source];
    }
    [self.qyParm_avatarImageView qyFunc_setImageWithUrl:model.fUser.user_avatar];
    
    //抽签
    if (model.isStop){
        self.gifImageView.hidden = true;
        [self.gifImageView stopAnimating];
        self.collectionView.hidden = false;
        NSArray *array = [self.layout.content componentsSeparatedByString:@","];
        self.gameDataArray = [NSMutableArray arrayWithArray:array];
        [self.collectionView reloadData];
    }else{
        
        if ([model.get_type isEqualToString:@"drawlot"]) {
            
            self.gifImageView.image = [SDAnimatedImage imageWithContentsOfFile:TUIKitFace(@"drawlot/drawlot.gif")];
        }else if ([model.get_type isEqualToString:@"dice"]){
            
            self.gifImageView.image = [SDAnimatedImage imageWithContentsOfFile:TUIKitFace(@"drawlot/dice.gif")];
        }else if ([model.get_type isEqualToString:@"finger"]){
            
            self.gifImageView.image = [SDAnimatedImage imageWithContentsOfFile:TUIKitFace(@"drawlot/finger.gif")];
        }
        
        self.gifImageView.hidden = false;
        [self.gifImageView startAnimating];
        self.collectionView.hidden = true;
    }
    
    [self setNeedsLayout];
    [self layoutIfNeeded];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    self.qyParm_avatarImageView.frame = self.layout.qyParm_avatarLayout;
    [self.qyParm_avatarImageView qyFunc_cornerAllCornersWithCornerRadius:self.qyParm_avatarImageView.height * 0.5];
    [self.qyParm_roleLabel qyFunc_cornerAllCornersWithCornerRadius:self.qyParm_roleLabel.height * 0.5];
    
    self.qyParm_nUserImageView.frame = self.layout.qyParm_newIconLayout;
    self.qyParm_nicknameLabel.frame = self.layout.qyParm_nicknameLayout;
    
    self.qyParm_contentLabel.frame = self.layout.qyParm_contentLayout;
    self.qyParm_bubbleView.frame = self.layout.qyParm_bubbleLayout;
    self.qyParm_chbubbleView.frame = self.layout.qyParm_bubbleLayout;
    self.qyParm_levelView.frame = CGRectMake(self.qyParm_nicknameLabel.left, self.qyParm_nicknameLabel.bottom, self.qyParm_levelView.width, self.qyParm_levelView.height);
    
    [self.qyParm_bubbleView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(5)];
    
    self.gifImageView.frame = self.layout.qyParm_bubbleLayout;
}


//加载uicolleciotnView
- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section
{
    return self.gameDataArray.count;
}
- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath{
    
    QYCLA_VoiceRoomMessageChatModel *model = (QYCLA_VoiceRoomMessageChatModel *)self.layout.model;
    
    if ([model.get_type isEqualToString:@"drawlot"]) {
        return CGSizeMake(kScaleWidth(30), kScaleWidth(49));
    }else if ([model.get_type isEqualToString:@"dice"]){
        return CGSizeMake(kScaleWidth(40), kScaleWidth(49));
    }else if ([model.get_type isEqualToString:@"finger"]){
        return CGSizeMake(kScaleWidth(49), kScaleWidth(49));
    }
    return CGSizeMake(kScaleWidth(30), kScaleWidth(49));
}
-(__kindof UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath
{
    YZEGameImageCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"YZEGameImageCell" forIndexPath:indexPath];
    NSString *path = [self.gameDataArray ls_objectAtIndex:indexPath.row];
    QYCLA_VoiceRoomMessageChatModel *model = (QYCLA_VoiceRoomMessageChatModel *)self.layout.model;

    [cell setData:path type:model.get_type];
    return cell;
}



-(UICollectionView *)collectionView{
    if (!_collectionView){
        
        UICollectionViewFlowLayout * layout = [[UICollectionViewFlowLayout alloc] init];
        layout.minimumInteritemSpacing = kScaleWidth(4);
        layout.minimumLineSpacing = kScaleWidth(4);
        layout.sectionInset = UIEdgeInsetsMake(kScaleWidth(4),kScaleWidth(4), 0, kScaleWidth(4));
  
        _collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
        _collectionView.delegate = self;
        _collectionView.dataSource = self;
        _collectionView.showsHorizontalScrollIndicator = NO;
        _collectionView.showsVerticalScrollIndicator = NO;
        
        [_collectionView registerClass:[YZEGameImageCell class] forCellWithReuseIdentifier:@"YZEGameImageCell"];
        [self.contentView addSubview:_collectionView];
        _collectionView.backgroundColor = [UIColor clearColor];
        [_collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.equalTo(self.qyParm_chbubbleView);
            make.top.equalTo(self.qyParm_chbubbleView);
            make.bottom.equalTo(self.qyParm_chbubbleView);
        }];
    }
    return _collectionView;
}
@end



