
#import "QYCLA_PartyGameListView.h"
#import "WHC_AutoLayout.h"
#import "UIScrollView+EmptyDataSet.h"

#import "QYCLA_PartyGameModel.h"
#import "QYCLA_PartyGameDetailView.h"

@interface YZEPartyGameListCell : UITableViewCell
@property (nonatomic, weak) UIView *qyParm_bgView;

@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UILabel *titleLabel2;

@end


static NSString *const reuseId = @"YZEPartyGameListCell";
@implementation YZEPartyGameListCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    YZEPartyGameListCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[YZEPartyGameListCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    return cell;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self qyFunc_setUpCell];
    }
    return self;
}

- (void)qyFunc_setUpCell {
    self.backgroundColor = [UIColor clearColor];
    UIView *view = [UIView new];
    view.backgroundColor = kRGBColor(0xFFFFFF, 0.2);
    [self.contentView addSubview:view];
    self.qyParm_bgView = view;
    view.whc_Size(kScaleWidth(345), kScaleWidth(76)).whc_Center(0, 0);
    
    UIImageView *iconImageView = [[UIImageView alloc] initWithImage:kIMAGEMake(kHMD("live_icon_right"))];

    [view addSubview:iconImageView];
    
    iconImageView.whc_RightSpace(kMargin16).whc_TopSpace(kMargin15);
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.font = kGlobelRegularFont(14);
    titleLabel.textColor = [UIColor whiteColor];
    [view addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    UILabel *titleLabel2 = [[UILabel alloc] init];
    titleLabel2.font = kGlobelRegularFont(12);
    titleLabel2.textColor = kRGBColor(0xffffff, 0.5);
    [view addSubview:titleLabel2];
    self.titleLabel2 = titleLabel2;
    
    titleLabel.whc_LeftSpace(kMargin16).whc_RightSpaceToView(3, iconImageView).whc_CenterYToView(0, iconImageView);
    
    titleLabel2.whc_LeftSpace(kMargin16).whc_RightSpace(kMargin15).whc_TopSpaceToView(0, titleLabel).whc_BottomSpace(0);
}

- (void)layoutSubviews{
    [super layoutSubviews];
    [self.qyParm_bgView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(6)];
}

@end

@interface QYCLA_PartyGameListView ()<UIGestureRecognizerDelegate, UITableViewDelegate, UITableViewDataSource,DZNEmptyDataSetSource>

@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UITableView *tableView;

@property (nonatomic, weak) UIButton *qyParm_addBtn;
@property (nonatomic, strong) NSArray *qyParm_gameArrays;
@end


@implementation QYCLA_PartyGameListView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self qyFunc_addGesture];
        [self qyFunc_setUpView];
        [self qyFunc_showView];
        [QYCLA_MGJRouter registerURLPattern:kHMD("yze_/voiceRoomGame/touchMyPlay") toHandler:^(NSDictionary *routerParameters) {


            [self qyFunc_hideView];
        }];
    }
    return self;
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


- (void)qyFunc_setUpView {
    
    CGFloat containerViewX = 0;
    CGFloat containerViewY = self.height;
    CGFloat containerViewW = self.width;
    CGFloat containerViewH = kScaleWidth(320) + kSafeAreaBottomHeight;
    CGRect containerViewF = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    UIView *containerView = [[UIView alloc] init];
    containerView.frame = containerViewF;
    containerView.backgroundColor = [UIColor clearColor];
    [self addSubview:containerView];
    self.containerView = containerView;
    
    UIImageView *img = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("room_show_game_listbg"))];

    [containerView addSubview:img];
    img.whc_BottomSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(290)+kSafeAreaBottomHeight);
    UIImageView *img2 = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("room_show_game_listhead"))];

    [containerView addSubview:img2];
    img2.whc_Width(kScaleWidth(263)).whc_Height(kScaleWidth(57)).whc_CenterX(0).whc_BottomSpaceToView(kScaleWidth(24), img);

    
    
    UITableView *table = [UITableView new];
    table.showsVerticalScrollIndicator = false;
    table.separatorStyle = UITableViewCellSeparatorStyleNone;
    table.backgroundColor = [UIColor clearColor];
    self.tableView = table;
    table.delegate = self;
    table.dataSource = self;
    [containerView addSubview:table];
    table.emptyDataSetSource = self;
    table.whc_BottomSpace(0).whc_TopSpaceToView(10, img2).whc_LeftSpace(0).whc_RightSpace(0);
        
    UIButton *but = [UIButton new];
    but.hidden = true;
    [but.titleLabel setFont:kGlobelRegularFont(12)];
    [but setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    [but setTitle:@"添加玩法" forState:UIControlStateNormal];
    [but setBackgroundColor:kThemeColor];
    [containerView addSubview:but];
    but.whc_Size(kScaleWidth(164), kScaleWidth(34)).whc_CenterX(0).whc_BottomSpace(kMargin15);
    kCornerViewBorderRadius(but, kScaleWidth(17), 0, [UIColor clearColor]);
    self.qyParm_addBtn = but;
    MJWeakSelf
    [but addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [QYCLA_MGJRouter openURL:qyParm_MCORoomClickGameAddBtnRouter];
        [weakSelf qyFunc_hideView];
    }];
}
- (void)setRoomId:(NSString *)roomId{
    _roomId = roomId;
    [self getData];
}
- (void)getData {
    MJWeakSelf
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("live/room/getRoomGameMethod") pamameters:@{@"room_id":self.roomId} qySucHandler:^(id  _Nonnull responseObject) {


        NSArray *arr = [NSArray yy_modelArrayWithClass:[QYCLA_PartyGameModel class] json:[[[responseObject objectForKey:@"d"] objectForKey:@"list"] yy_modelToJSONString]];



        if (arr.count > 0) {
            weakSelf.qyParm_gameArrays = arr;
            [weakSelf.tableView reloadData];
            weakSelf.qyParm_addBtn.hidden = true;
        }else{
            if (weakSelf.qyParm_isAdmin) {
                weakSelf.qyParm_addBtn.hidden = false;
            }
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}


- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.qyParm_gameArrays.count;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return kScaleWidth(80);
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    YZEPartyGameListCell *cell = [YZEPartyGameListCell qyFunc_cellWithTableView:tableView];
    QYCLA_PartyGameModel *model = self.qyParm_gameArrays[indexPath.row];
    cell.titleLabel.text = model.room_game_name;
    cell.titleLabel2.text = model.room_game_detail;
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    QYCLA_PartyGameDetailView *view = [[QYCLA_PartyGameDetailView alloc]initWithFrame:vc.view.bounds];
    QYCLA_PartyGameModel *model = self.qyParm_gameArrays[indexPath.row];
    view.roomId = self.roomId;
    view.gameId = model.room_game_id;
    [view setDataText:model.room_game_name :model.room_game_detail];
    [vc.view addSubview:view];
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

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    
}

- (NSArray *)qyParm_gameArrays{
    if (!_qyParm_gameArrays) {
        _qyParm_gameArrays = @[];
    }
    return _qyParm_gameArrays;
}


- (NSAttributedString *)titleForEmptyDataSet:(UIScrollView *)scrollView
{
    NSMutableAttributedString *string = [[NSMutableAttributedString alloc] initWithString:@"还没有互动玩法哦"];
    string.yy_color = [UIColor whiteColor];
    string.yy_font = kGlobelRegularFont(12);
    return string;
}

- (UIImage *)imageForEmptyDataSet:(UIScrollView *)scrollView {
    return kListNullImage;

}
@end
