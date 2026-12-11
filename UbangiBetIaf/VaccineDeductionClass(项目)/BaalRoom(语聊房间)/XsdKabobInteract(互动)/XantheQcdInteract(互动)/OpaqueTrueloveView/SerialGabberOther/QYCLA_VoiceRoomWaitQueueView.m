
#define AVATAR_WIDTH_HEIGHT kScaleWidth(37)
#define ROW_HEIGHT kScaleWidth(52)

#import "QYCLA_VoiceRoomWaitQueueView.h"
#import "QYCLA_GradientButton.h"

@interface YZEVoiceRoomWaitQueueModel : NSObject

@property (nonatomic, copy) NSString *user_id;
@property (nonatomic, copy) NSString *user_avatar;
@property (nonatomic, copy) NSString *user_nickname;
@property (nonatomic, assign) NSInteger index;
@property (nonatomic, copy) NSString *team_select;
@end

@implementation YZEVoiceRoomWaitQueueModel



@end

@interface YZEVoiceRoomWaitQueueCell : UITableViewCell
@property (nonatomic, strong) QYCLA_VoiceRoomBaseModel *qyParm_baseModel;
@property (nonatomic, weak) UILabel *qyParm_indexLabel;
@property (nonatomic, weak) UIImageView *qyParm_avatarImageView;
@property (nonatomic, weak) UILabel *qyParm_nicknameLabel;
@property (nonatomic, weak) QYCLA_GradientButton *qyParm_onMicButton;
@property (nonatomic, weak) UIImageView *qyParm_medalImageView;
@property (nonatomic, copy) void (^qyParm_operationHandler)(void);
@property (nonatomic, weak) UILabel *qyParm_teamLabel;


@end

static NSString * const reuseId = @"YZEVoiceRoomWaitQueueCell";
@implementation YZEVoiceRoomWaitQueueCell

+ (instancetype)qyFunc_cellWithTableview:(UITableView *)tableView qyParm_baseModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel operationHandler:(void (^)(void))qyParm_operationHandler {
    
    YZEVoiceRoomWaitQueueCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[YZEVoiceRoomWaitQueueCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId qyParm_baseModel:qyParm_baseModel operationHandler:qyParm_operationHandler];
    }
    
    return cell;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier qyParm_baseModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel operationHandler:(void (^)(void))qyParm_operationHandler {
    
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        self.qyParm_baseModel = qyParm_baseModel;
        self.qyParm_operationHandler = qyParm_operationHandler;
        
        [self qyFunc_setUpCell];
        
    }
    return self;
}



- (void)qyFunc_setUpCell {
    
    
    UILabel *qyParm_indexLabel = [[UILabel alloc] init];
    qyParm_indexLabel.textColor =kTitleColor222;
    qyParm_indexLabel.font = kGlobelRegularFont(14);
    [self.contentView addSubview:qyParm_indexLabel];
    self.qyParm_indexLabel = qyParm_indexLabel;
    
    
    UIImageView *qyParm_avatarImageView = [[UIImageView alloc] init];
    qyParm_avatarImageView.contentMode = UIViewContentModeScaleAspectFill;
    [self.contentView addSubview:qyParm_avatarImageView];
    self.qyParm_avatarImageView = qyParm_avatarImageView;
    
    
    UILabel *qyParm_nicknameLabel = [[UILabel alloc] init];
    qyParm_nicknameLabel.textColor =kTitleColor222;
    qyParm_nicknameLabel.font = kGlobelRegularFont(12);
    [self.contentView addSubview:qyParm_nicknameLabel];
    self.qyParm_nicknameLabel = qyParm_nicknameLabel;
    
    if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagBattle] && self.qyParm_baseModel.is_onHost == NO) {
        
        
        UILabel *qyParm_teamLabel = [[UILabel alloc] init];
        qyParm_teamLabel.font = kGlobelRegularFont(12);
        [self.contentView addSubview:qyParm_teamLabel];
        self.qyParm_teamLabel = qyParm_teamLabel;
        
    }
    
    if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagRadio]) {
        
        
        UIImageView *qyParm_medalImageView = [[UIImageView alloc] init];
        [self.contentView addSubview:qyParm_medalImageView];
        self.qyParm_medalImageView = qyParm_medalImageView;
        
    }
    
    if (self.qyParm_baseModel.is_onHost == YES) {
        QYCLA_GradientButton *qyParm_onMicButton = [[QYCLA_GradientButton alloc] init];
        qyParm_onMicButton.qyParm_gradientType = YZEGradientTypeLeftBottomToRightTop;
        [qyParm_onMicButton setTitle:@"上麦" forState:UIControlStateNormal];
        qyParm_onMicButton.titleLabel.font = kGlobelRegularFont(12);
        [qyParm_onMicButton addTarget:self action:@selector(buttonClick:) forControlEvents:UIControlEventTouchUpInside];
        qyParm_onMicButton.layer.masksToBounds = YES;
        qyParm_onMicButton.layer.cornerRadius = kScaleWidth(12.5);
        [self.contentView addSubview:qyParm_onMicButton];
        self.qyParm_onMicButton = qyParm_onMicButton;
        
        if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagBattle]) {
            [qyParm_onMicButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
        } else {
            qyParm_onMicButton.layer.borderWidth = 1;
            qyParm_onMicButton.layer.borderColor = kThemeColor.CGColor;
            [qyParm_onMicButton setTitleColor:kThemeColor forState:UIControlStateNormal];
        }
    }
}


- (void)qyFunc_setCellDataWithModel:(YZEVoiceRoomWaitQueueModel *)model {
    
    self.qyParm_indexLabel.text = [NSString stringWithFormat:kHMD("%ld"), model.index];



    [self.qyParm_avatarImageView qyFunc_setImageWithUrl:model.user_avatar];
    
    self.qyParm_nicknameLabel.text = model.user_nickname;
    
    
    
    if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagBattle]) {
        
        if ([model.team_select isEqualToString:kHMD("blue")]) {

            
            self.qyParm_onMicButton.qyParm_gradientColorArrays = @[kColor(0x00D9EE), kColor(0x00A7FF)];
            
            self.qyParm_teamLabel.text = @"报名蓝队";
            self.qyParm_teamLabel.textColor = kColor(0x28B6FF);
            
        } else if ([model.team_select isEqualToString:kHMD("red")]) {

            self.qyParm_onMicButton.qyParm_gradientColorArrays = @[kColor(0xFF59B7), kColor(0xFF3092)];
            
            self.qyParm_teamLabel.text = @"报名红队";
            self.qyParm_teamLabel.textColor = kColor(0xFF2089);
            
        } else {
            
            self.qyParm_onMicButton.qyParm_gradientColorArrays = @[kColor(0xD58DFF), kThemeColor];
            
           
            
            self.qyParm_teamLabel.text = @"随机选择";
            self.qyParm_teamLabel.textColor = kTitleColor222;
        }
        
        [self.qyParm_onMicButton setNeedsDisplay];
        
    } else if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagRadio]) {
    
        if ([model.team_select isEqualToString:kHMD("gold_guard")]) {

            
            self.qyParm_medalImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("medal_gold")];

            
        } else if ([model.team_select isEqualToString:kHMD("silver_guard")]) {

            
            self.qyParm_medalImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("medal_silver")];

            
        } else if ([model.team_select isEqualToString:kHMD("bronze_guard")]) {

            
            self.qyParm_medalImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("medal_bronze")];

            
        }
        self.qyParm_onMicButton.qyParm_gradientColorArrays = @[kColor(0xffffff), kColor(0xffffff)];
    } else {
      
        self.qyParm_onMicButton.qyParm_gradientColorArrays = @[kColor(0xffffff), kColor(0xffffff)];
    }
    
    
    
    [self setNeedsLayout];
    [self layoutIfNeeded];
}

- (void)buttonClick:(UIButton *)sender {
    
    if (self.qyParm_operationHandler) {
        self.qyParm_operationHandler();
    }
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat avatarImageViewW = AVATAR_WIDTH_HEIGHT;
    CGFloat avatarImageViewH = AVATAR_WIDTH_HEIGHT;
    CGFloat avatarImageViewX = kScaleWidth(34);
    CGFloat avatarImageViewY = (self.height - avatarImageViewH) * 0.5;
    self.qyParm_avatarImageView.frame = CGRectMake(avatarImageViewX, avatarImageViewY, avatarImageViewW, avatarImageViewH);
    [self.qyParm_avatarImageView qyFunc_cornerAllCornersWithCornerRadius:self.qyParm_avatarImageView.height * 0.5];
    
    CGFloat indexLabelX = kMargin15;
    CGFloat indexLabelY = 0;
    CGFloat indexLabelW = avatarImageViewX - indexLabelX;
    CGFloat indexLabelH = self.height;
    self.qyParm_indexLabel.frame = CGRectMake(indexLabelX, indexLabelY, indexLabelW, indexLabelH);
    
    CGFloat nicknameLabelX = self.qyParm_avatarImageView.right + kScaleWidth(11);
    CGFloat nicknameLabelY = 0;
    CGFloat nicknameLabelH = self.height;
    CGFloat nicknameLabelW = [self.qyParm_nicknameLabel.text qyFunc_sizeWithFont:self.qyParm_nicknameLabel.font].width;
    self.qyParm_nicknameLabel.frame = CGRectMake(nicknameLabelX, nicknameLabelY, nicknameLabelW, nicknameLabelH);
    
    
    if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagRadio]) {
        
        
        CGFloat medalImageViewW = kScaleWidth(24);
        CGFloat medalImageViewH = kScaleWidth(24);
        CGFloat medalImageViewX = self.qyParm_nicknameLabel.right + kScaleWidth(5);
        CGFloat medalImageViewY = nicknameLabelY + (nicknameLabelH - medalImageViewH) * 0.5;
        self.qyParm_medalImageView.frame = CGRectMake(medalImageViewX, medalImageViewY, medalImageViewW, medalImageViewH);
        
    }
    
    if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagBattle] && self.qyParm_baseModel.is_onHost == NO) {
        
        
        CGFloat teamLabelW = kScaleWidth(60);
        CGFloat teamLabelX = self.width - teamLabelW - kMargin16;
        CGFloat teamLabelY = 0;
        CGFloat teamLabelH = self.height;
        self.qyParm_teamLabel.frame = CGRectMake(teamLabelX, teamLabelY, teamLabelW, teamLabelH);
        
    }
    
    if (self.qyParm_baseModel.is_onHost) {
        
        
        CGFloat onMicButtonW = kScaleWidth(60);
        CGFloat onMicButtonH = kScaleWidth(25);
        CGFloat onMicButtonX = self.width - onMicButtonW - kMargin16;
        CGFloat onMicButtonY = (self.height - onMicButtonH) * 0.5;
        self.qyParm_onMicButton.frame = CGRectMake(onMicButtonX, onMicButtonY, onMicButtonW, onMicButtonH);

    }
    
}

@end


@interface QYCLA_VoiceRoomWaitQueueView ()<UITableViewDataSource, UIGestureRecognizerDelegate>
@property (nonatomic, strong) QYCLA_VoiceRoomBaseModel *qyParm_baseModel;
@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, weak) UIButton *qyParm_exitButton;
@property (nonatomic, strong) NSMutableArray *dataSoureArray;
@property (nonatomic, assign) NSInteger qyParm_waitCount;

@property (nonatomic, assign) BOOL qyParm_isOrder;

@end

@implementation QYCLA_VoiceRoomWaitQueueView



- (instancetype)initWithFrame:(CGRect)frame qyParm_baseModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel{
    
    if (self = [super initWithFrame:frame]) {
        
        self.qyParm_baseModel = qyParm_baseModel;
        
        [self qyFunc_setUpView];
        
        [self qyFunc_getData];
        
        [self qyFunc_addGesture];
        
        [self qyFunc_showView];
        
        [self qyFunc_addNotification];
    }
    return self;
}

- (instancetype)initWithFrame:(CGRect)frame qyParm_baseModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel withOrder:(BOOL)qyParm_isOrder {
    
    if (self = [super initWithFrame:frame]) {
        
        self.qyParm_isOrder = qyParm_isOrder;
        
        self.qyParm_baseModel = qyParm_baseModel;
        
        [self qyFunc_setUpView];
        
        [self qyFunc_getData];
        
        [self qyFunc_addGesture];
        
        [self qyFunc_showView];
        
        [self qyFunc_addNotification];
    }
    return self;
}

- (void)qyFunc_addNotification {
    
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_enterNormalSeat:) name:qyParm_MCOEnterNoramlSeatNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_enterSeatQueue:) name:qyParm_MCOEnterSeatQueueNotification object:nil];
   
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_leaveSeatQueue:) name:qyParm_MCOLeaveSeatQueueNotification object:nil];
  
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_clearSeatQueue:) name:qyParm_MCOClearSeatQueueNotification object:nil];
}

- (void)qyFunc_removeUserFromQueueWithUser_id:(NSString *)user_id {
    
    NSMutableArray *templeArray = [NSMutableArray arrayWithArray:self.dataSoureArray];
    
    for (YZEVoiceRoomWaitQueueModel *model in templeArray) {
        
        if ([model.user_id isEqualToString:user_id]) {
         
            [self.dataSoureArray removeObject:model];
            
            self.qyParm_waitCount --;
            
            break;
        }
    }
  
    if (self.qyParm_baseModel.is_onHost == YES) {
        
        self.titleLabel.text = [NSString stringWithFormat:@"当前排队人数：%ld", self.qyParm_waitCount];
        
    }
    
    [self.tableView reloadData];
    
}


- (void)qyFunc_addGesture {
    
    kWeakObj(self);
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        kStrongObj(self);
        [self qyFunc_hideView];
    }];
    tap.delegate = self;
    [self addGestureRecognizer:tap];
}

-(BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch{
    
    if ([touch.view isDescendantOfView:self.containerView]) {
        
        return NO;
    }
    
    return YES;
}

- (void)qyFunc_getData {
    
    NSMutableDictionary *qyParm_parameter = [NSMutableDictionary dictionary];
    qyParm_parameter[@"room_id"] = self.qyParm_baseModel.room_id;

    qyParm_parameter[@"page"] = @"1";

    qyParm_parameter[kHMD("pagesize")] = @"100";


    if (self.qyParm_isOrder) {
        qyParm_parameter[@"seat_number"] = @"9";
    }
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/seatWaitList") pamameters:qyParm_parameter qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        
        NSArray *qyParm_user_list = [data valueForKey:@"user_list"];


        
        for (NSInteger i = 0; i < qyParm_user_list.count; i++) {
            YZEVoiceRoomWaitQueueModel *model = [YZEVoiceRoomWaitQueueModel qyFunc_modelWithJson:qyParm_user_list[i]];
            model.index = i + 1;
            [self.dataSoureArray addObject:model];
        }
     
        
        [self.tableView reloadData];
        
        NSString *showStr = @"";



        if (self.qyParm_baseModel.is_applySeat == false && self.qyParm_baseModel.is_onHost) {
            NSString *qyParm_wait_count = [NSString stringWithFormat:@"%@", [data valueForKey:@"wait_count"]];
            if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagOrder]) {
                NSDictionary *wait_newcount = [data objectForKey:@"new_wait_count"];
                qyParm_wait_count = [NSString stringWithFormat:@"%@", [wait_newcount valueForKey:self.qyParm_isOrder?@"boss":@"ordinary"]];
            }
            self.qyParm_waitCount = [qyParm_wait_count integerValue];
            showStr = [NSString stringWithFormat:@"当前排队人数：%@", qyParm_wait_count];
        }else{
             NSString *my_wait_index = [NSString stringWithFormat:@"%@", [data valueForKey:@"my_wait_index"]];
            if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagOrder]) {
                NSDictionary *myIndex = [data objectForKey:kHMD("my_new_wait_index")];

                my_wait_index = [NSString stringWithFormat:@"%@", [myIndex valueForKey:@"index"]];
            }
            showStr = [NSString stringWithFormat:@"你当前排位：%@", my_wait_index];
        }
        
        self.titleLabel.text = showStr;


    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}

- (void)qyFunc_setUpView {
    
    
    CGFloat containerViewX = 0;
    CGFloat containerViewY = self.height;
    CGFloat containerViewW = self.width;
    CGFloat containerViewH = kScaleWidth(254) + kSafeAreaBottomHeight;
    CGRect containerViewF = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    UIView *containerView = [[UIView alloc] init];
    containerView.frame = containerViewF;
    containerView.backgroundColor = kColor(0xffffff);
    [self addSubview:containerView];
    self.containerView = containerView;
    [self.containerView qyFunc_cornerByRoundingCorners:UIRectCornerTopLeft | UIRectCornerTopRight cornerRadius:kScaleWidth(8)];
    
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.textColor = kTitleColor222;
    titleLabel.font = kGlobelMediumFont(14);
    titleLabel.textAlignment = NSTextAlignmentCenter;
    [containerView addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    
    UITableView *tableView = [[UITableView alloc] init];
    tableView.dataSource = self;
    tableView.rowHeight = ROW_HEIGHT;
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    [containerView addSubview:tableView];
    self.tableView = tableView;
    
    
    if (((self.qyParm_baseModel.is_applyBossSeat || self.qyParm_baseModel.is_applySeat) && self.qyParm_baseModel.is_onHost == NO)||self.qyParm_baseModel.is_onHost) {
        
        UIButton *qyParm_exitButton = [[UIButton alloc] init];
        [qyParm_exitButton setTitle:self.qyParm_baseModel.is_onHost?@"清空麦序":@"退出队列" forState:UIControlStateNormal];
        [qyParm_exitButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
        qyParm_exitButton.titleLabel.font = kGlobelRegularFont(12);
        [qyParm_exitButton addTarget:self action:@selector(buttonClick:) forControlEvents:UIControlEventTouchUpInside];
        [containerView addSubview:qyParm_exitButton];
        self.qyParm_exitButton = qyParm_exitButton;
    }
    
}

- (void)buttonClick:(UIButton *)sender {
    if (self.qyParm_baseModel.is_onHost) {
        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagOrder]) {
            parameters[@"category"] = self.qyParm_isOrder?kHMD("boss"):kHMD("ordinary");

        }else{
            parameters[@"category"] = kHMD("all");

        }
        parameters[@"room_id"] = self.qyParm_baseModel.room_id;



        [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/clearSeatWaitList") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

            [self qyFunc_hideView];
            [Toast showTipsViewWithString:@"清空成功"];
        } qyFiaHandler:^(NSError * _Nonnull error) {
        }];
        return;
    }
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"room_id"] = self.qyParm_baseModel.room_id;


    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/cancelWaitSeat") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        [self qyFunc_hideView];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
    
}


- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSoureArray.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    YZEVoiceRoomWaitQueueModel *model = self.dataSoureArray[indexPath.row];
    
    kWeakObj(self);
    YZEVoiceRoomWaitQueueCell *cell = [YZEVoiceRoomWaitQueueCell qyFunc_cellWithTableview:tableView qyParm_baseModel:self.qyParm_baseModel operationHandler:^{
        kStrongObj(self);
        YZEVoiceRoomWaitQueueModel *model = self.dataSoureArray[indexPath.row];
        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        parameters[@"room_id"] = self.qyParm_baseModel.room_id;
        parameters[@"user_id"] = model.user_id;
        
        if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagRadio]) {
            if ([model.team_select isEqualToString:kHMD("gold_guard")]) {
                parameters[@"seat_number"] = @"1";
            } else if ([model.team_select isEqualToString:kHMD("silver_guard")]) {
                parameters[@"seat_number"] = @"2";
            } else if ([model.team_select isEqualToString:kHMD("bronze_guard")]) {
                parameters[@"seat_number"] = @"3";
            }
        }else if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagOrder] && self.qyParm_isOrder) {
            parameters[@"seat_number"] = @"9";
        }else if ([self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagBiding]){
            parameters[@"seat_number"] = @"7";
        }
        
        [QYCLA_CommonRequestManager qyFunc_inviteSeatWithParameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
            
        }];
        
    }];
    
    [cell qyFunc_setCellDataWithModel:model];
    
    return cell;
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat titleLabelX = 0;
    CGFloat titleLabelY = kScaleWidth(18);
    CGFloat titleLabelW = self.containerView.width;
    CGFloat titleLabelH = kScaleWidth(17);
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    
    CGFloat tableViewX = 0;
    CGFloat tableViewY = kScaleWidth(46.5);
    CGFloat tableViewW = self.containerView.width;
    CGFloat tableViewH = self.containerView.height - tableViewY;
    

    if (((self.qyParm_baseModel.is_applyBossSeat == YES || self.qyParm_baseModel.is_applySeat == YES) && self.qyParm_baseModel.is_onHost == NO)||self.qyParm_baseModel.is_onHost) {
        CGFloat exitButtonW = kScaleWidth(164);
        CGFloat exitButtonH = kScaleWidth(34);
        CGFloat exitButtonX = (self.containerView.width - exitButtonW) * 0.5;
        CGFloat exitButtonY = self.containerView.height - exitButtonH - kScaleWidth(18);
        self.qyParm_exitButton.frame = CGRectMake(exitButtonX, exitButtonY, exitButtonW, exitButtonH);
        [self.qyParm_exitButton qyFunc_cornerWithRectCorner:^(YZERectCorner * _Nonnull rectCorner) {
            rectCorner.fillColor = kThemeColor;
            rectCorner.radius = YZERectSameCornerRadiusMake(exitButtonH * 0.5);
        }];
        tableViewH = exitButtonY - tableViewY;
    }
    self.tableView.frame = CGRectMake(tableViewX, tableViewY, tableViewW, tableViewH);
    
}

- (void)qyFunc_showView {
   
    self.containerView.top = self.height;
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.bottom = self.height;
    }];
    
}

- (void)qyFunc_hideView {
    
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.top = self.height;
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
    
}

- (void)qyFunc_enterNormalSeat:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    NSString *wait_user_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"wait_user_id"]];
    
    NSDictionary *qyParm_fuser = [data valueForKey:@"fuser"];

    if (![wait_user_id isEqualToString:@"0"]) {

        NSString *user_id = [NSString stringWithFormat:@"%@", [qyParm_fuser valueForKey:@"user_id"]];
        
        [self qyFunc_removeUserFromQueueWithUser_id:user_id];
    }
}

- (void)qyFunc_enterSeatQueue:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    
    NSString *user_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"user_id"]];
    
    NSString *qyParm_wait_count = [NSString stringWithFormat:@"%@", [data valueForKey:@"wait_count"]];
    
    self.qyParm_waitCount = [qyParm_wait_count integerValue];
    
    self.titleLabel.text = [NSString stringWithFormat:@"当前排队人数：%@", qyParm_wait_count];
    
    NSDictionary *qyParm_fuser = [data valueForKey:@"fuser"];


    
    YZEVoiceRoomWaitQueueModel *model = [[YZEVoiceRoomWaitQueueModel alloc] init];
    model.index = self.dataSoureArray.count + 1;
    model.user_avatar = [NSString stringWithFormat:@"%@", [qyParm_fuser valueForKey:@"user_avatar"]];
    model.user_nickname = [NSString stringWithFormat:@"%@", [qyParm_fuser valueForKey:@"user_nickname"]];
    model.user_id = user_id;
    model.team_select = [data valueForKey:kHMD("team_select")];

    
    [self.dataSoureArray addObject:model];
    
    [self.tableView reloadData];
}

- (void)qyFunc_leaveSeatQueue:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    
    NSString *user_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"user_id"]];
    
    [self qyFunc_removeUserFromQueueWithUser_id:user_id];
}

- (void)qyFunc_clearSeatQueue:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    NSString *category = [data valueForKey:@"category"];



    NSString *room_id = [data valueForKey:@"room_id"];



    if ([room_id isEqualToString:self.qyParm_baseModel.room_id]) {
        if (self.qyParm_isOrder && [category isEqualToString:kHMD("boss")]) {


            [self qyFunc_hideView];
        }else if (!self.qyParm_isOrder && ([category isEqualToString:kHMD("ordinary")]||[category isEqualToString:kHMD("all")])){



            [self qyFunc_hideView];
        }
    }

}


- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

- (NSMutableArray *)dataSoureArray {
    
    if (!_dataSoureArray) {
        _dataSoureArray = [NSMutableArray array];
    }
    return _dataSoureArray;
}

@end
