
#define COLUMN_COUNT 4

#import "VoiceRoomGameView.h"
#import "QYCLA_JPSuspensionEntrance.h"
#import "QYCLA_ReportBaseController.h"
#import "QYCLA_SetRoomController.h"
#import "QYCLA_VoiceRoomBaseController.h"
#import <ShareSDKExtension/ShareSDK+Extension.h>
#import "QYCLA_ShareManager.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_WQWMainPartyCell.h"
#import "QYCLA_SVGPas.h"
#import "QYCLA_HomeCategoryModel.h"
#import "QYCLA_VoiceRoomTool.h"
#import "QYCLA_YZEUIKit.h"
#import "GameModel.h"


@interface TFGameViewCell : UICollectionViewCell

@property (nonatomic, weak) UIImageView *qyParm_iconImage;
@property (nonatomic, weak) UILabel *titleLabel;
@end

@implementation TFGameViewCell

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        UIImageView *qyParm_iconImage = [[UIImageView alloc] init];
        [self.contentView addSubview:qyParm_iconImage];
        self.qyParm_iconImage = qyParm_iconImage;
        
        UILabel *titleLabel = [[UILabel alloc] init];
        titleLabel.textAlignment = NSTextAlignmentCenter;
        titleLabel.font = kGlobelRegularFont(10);
        titleLabel.textColor = kTitleColor666;
        [self.contentView addSubview:titleLabel];
        self.titleLabel = titleLabel;
    }
    return self;
}

- (void)qyFunc_setCellDataWithModel:(GameModel *)model {
    
    [self.qyParm_iconImage qyFunc_setImageUserWithUrl:model.gameSmallIcon];
    
    self.titleLabel.text = model.gameName;
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat iconImageH = kScaleWidth(42);
    CGFloat titleLabelH = kScaleWidth(12);
    CGFloat margin = kScaleWidth(9);
    
    
    
    CGFloat iconImageY = (self.height - iconImageH - titleLabelH - margin) * 0.5;
    CGFloat iconImageW = iconImageH;
    CGFloat iconImageX = (self.width - iconImageW) * 0.5;
    self.qyParm_iconImage.frame = CGRectMake(iconImageX, iconImageY, iconImageW, iconImageH);
    
    CGFloat titleLabelX = 0;
    CGFloat titleLabelY = self.qyParm_iconImage.bottom + margin;
    CGFloat titleLabelW = self.width;
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
}

@end



@interface VoiceRoomGameView ()<UIGestureRecognizerDelegate, UICollectionViewDataSource, UICollectionViewDelegate>
@property (nonatomic, weak) UIView *bgView;

@property (nonatomic, weak) UICollectionView *collectionView;
@property (nonatomic, strong) NSArray *gameArray;
@property (nonatomic, strong) QYCLA_VoiceRoomBaseModel *qyParm_baseModel;
@end

@implementation VoiceRoomGameView


- (instancetype)initWithGameFrame:(CGRect)frame qyParm_baseModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel gameArray:(NSArray *)gameArray {
    
    if (self = [super initWithFrame:frame]) {
      
        self.qyParm_baseModel = qyParm_baseModel;
        self.gameArray = gameArray;
        [self qyFunc_setUpView];
        self.bgView.height += kScaleWidth(40);
        self.collectionView.whc_TopSpace(kScaleWidth(40));
        UILabel *lab = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(16)];
        [self.bgView addSubview:lab];
        lab.text = @"游戏";
        lab.whc_CenterX(0).whc_TopSpace(kScaleWidth(12));

        [self qyFunc_addGesture];
        
        [self qyFunc_showView];
    }
    return self;
}

-(void)setGameArray:(NSArray *)gameArray {
    _gameArray = gameArray;
}
- (void)qyFunc_addGesture {
    
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_hideView)];
    tap.delegate = self;
    [self addGestureRecognizer:tap];
}

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch{
 
    if ([touch.view isDescendantOfView:self.bgView]) {
        
        return NO;
    }
    return YES;
}
- (void)qyFunc_setUpView {
    
    CGFloat itemWidth = kScaleWidth(75);
    CGFloat qyParm_itemHeight = kScaleWidth(88);
    CGFloat qyParm_lineSpace = kScaleWidth(1);
    CGFloat insetHeight = kScaleWidth(5);
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.itemSize = CGSizeMake(itemWidth, qyParm_itemHeight);
    layout.minimumInteritemSpacing = 0;
    layout.minimumLineSpacing = qyParm_lineSpace;
    
    NSInteger row = (self.gameArray.count + COLUMN_COUNT - 1) / COLUMN_COUNT;
    
    CGFloat collectionViewX = 0;
    CGFloat collectionViewW = self.width;
    CGFloat collectionViewH = row * (qyParm_itemHeight + qyParm_lineSpace) - 1 + insetHeight * 2 + kSafeAreaBottomHeight;
    CGFloat collectionViewY = self.height;
    CGRect collectionViewF = CGRectMake(collectionViewX, collectionViewY, collectionViewW, collectionViewH);
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:collectionViewF collectionViewLayout:layout];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.backgroundColor = [UIColor clearColor];
    [collectionView registerClass:[TFGameViewCell class] forCellWithReuseIdentifier:@"TFGameViewCell"];
    self.collectionView = collectionView;
    
    collectionView.contentInset = UIEdgeInsetsMake(0, kScaleWidth(22), 0, kScaleWidth(22));

    UIView *view = [UIView new];
    self.bgView = view;
    view.frame = collectionViewF;
    [self addSubview:view];
    
    UIImageView *img = [[UIImageView alloc]initWithImage:[UIImage imageWithQQCorner:^(QQCorner *corner) {
        corner.fillColor = kWhiteColor;
        corner.radius = QQRadiusMake(12, 12, 0, 0);
    } size:CGSizeMake(kWidth, 12+collectionViewH)]];
    [view addSubview:img];
    [img whc_AutoSize:0 top:-10 right:0 bottom:0];
    
    [view addSubview:collectionView];
    [collectionView whc_AutoSize:0 top:0 right:0 bottom:0];

}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.gameArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    TFGameViewCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"TFGameViewCell" forIndexPath:indexPath];
    [cell qyFunc_setCellDataWithModel:[self.gameArray ls_objectAtIndex:indexPath.row]];
    return cell;
    
}


- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
     
    
    GameModel *model = [self.gameArray ls_objectAtIndex:indexPath.row];
    
    if (![model.status isEqualToString:@"1"]) {
        [Toast showTipsViewWithString:model.noticeMessage];
        return;
    }
    
    if ([model.gameType isEqualToString:@"1"]) { //内嵌
        if ([model.gameCode isEqualToString:@"nugget"]) { //许愿瓶
            [QYCLA_MGJRouter openURL:kHMD("qyParm_MCORoomTouchNewGameEntce1")];
        }else if ([model.gameCode isEqualToString:@"egg"]) {//砸蛋
            [QYCLA_MGJRouter openURL:kHMD("qyParm_MCORoomTouchNewGameEntce2")];
        }else if ([model.gameCode isEqualToString:@"turnable"]) { //转盘
            [QYCLA_MGJRouter openURL:kHMD("qyParm_MCORoomTouchNewGameEntce3")];
        }else if ([model.gameCode isEqualToString:@"capsule_toys"]) { //扭蛋机
            [QYCLA_MGJRouter openURL:kHMD("qyParm_MCORoomTouchNewGameEntce4")];
        }
        [self qyFunc_hideView];
        return;
    }

    NSMutableDictionary *dic = [NSMutableDictionary dictionary];
    dic[@"roomId"] = self.qyParm_baseModel.room_id;
    dic[@"gameId"] = model.gameId;
    BOOL qyParm_isDev = [YZEJPushEnvironment isEqualToString:@"dev"] ? YES : NO;
    if (!qyParm_isDev) {
        dic[@"proxy"] = @"1";
    }else{
        dic[@"proxy"] = @"0";
    }
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:@"games/common/getGameInfo" pamameters:dic qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *dic = [NSDictionary dictionaryWithDictionary:responseObject[@"d"]];
        model.gameUrl = [NSString stringWithFormat:@"%@",dic[@"gameUrl"]];
        model.proxyFlag = [NSString stringWithFormat:@"%@",dic[@"proxyFlag"]];
        model.proxyPath = [NSString stringWithFormat:@"%@",dic[@"proxyPath"]];
        
        [QYCLA_MGJRouter openURL:kHMD("qyParm_MCORoomTouchNewGameWebView") withUserInfo:model.yy_modelToJSONObject completion:nil];
        [self qyFunc_hideView];
    } qyFiaHandler:^(NSError * _Nonnull error) {

    } showLoading:true];

}


- (void)qyFunc_showView {
   
    [UIView animateWithDuration:0.3 animations:^{
        
        self.bgView.bottom = self.height;
        
    }];
    
}

- (void)qyFunc_hideView {
    
    [UIView animateWithDuration:0.3 animations:^{
        
        self.bgView.top = self.height;
        
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
    
}







- (void)dealloc {
    
    kLog(@"---%@销毁了", self);
    
}



@end
