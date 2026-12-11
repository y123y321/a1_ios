
#import "QYCLA_JPGiftView.h"
#import "QYCLA_JPGiftCollectionViewCell.h"
#import "JPGiftCellModel.h"
#import "QYCLA_JPHorizontalLayout.h"

#define SCREEN_WIDTH ([UIScreen mainScreen].bounds.size.width)
#define SCREEN_HEIGHT ([UIScreen mainScreen].bounds.size.height)

#define iPhoneX ([UIScreen instancesRespondToSelector:@selector(currentMode)] ? CGSizeEqualToSize(CGSizeMake(1125, 2436), [[UIScreen mainScreen] currentMode].size) : NO)
#define STATUS_BAR_HEIGHT (iPhoneX ? 44.f : 20.f)
#define Nav_Bar_HEIGHT (iPhoneX ? 88.f : 64.f)
#define Nav_Status_Height (STATUS_BAR_HEIGHT+Nav_Bar_HEIGHT)
#define TAB_BAR_HEIGHT (iPhoneX ? (49.f+34.f) : 49.f)
#define HOME_INDICATOR_HEIGHT (iPhoneX ? 34.f : 0.f)
#define Bottom_Margin(margin) ((margin)+HOME_INDICATOR_HEIGHT)

static NSString *cellID = @"QYCLA_JPGiftCollectionViewCell";

@interface QYCLA_JPGiftView()<UICollectionViewDelegate,UICollectionViewDataSource>



@property(nonatomic,strong) UIView *bottomView;



@property(nonatomic,strong) UICollectionView *collectionView;



@property(nonatomic,strong) UILabel *qyParm_ccbLabel;



@property(nonatomic,strong) JPGiftCellModel *qyParm_preModel;



@property(nonatomic,strong) UIPageControl *pageControl;



@property(nonatomic,strong) UILabel *qyParm_moneyLabel;

@end

@implementation QYCLA_JPGiftView


- (instancetype)init
{
    self = [super init];
    if (self) {
        
        self.backgroundColor = [UIColor clearColor];
        self.frame = CGRectMake(0, SCREEN_HEIGHT, SCREEN_WIDTH, SCREEN_HEIGHT);

        [self p_SetUI];
    }
    return self;
}


- (void)p_SetUI {
    
    UIView *bottomView = [[UIView alloc] initWithFrame: CGRectMake(0, self.frame.size.height-Bottom_Margin(44), self.frame.size.width, Bottom_Margin(44))];
    bottomView.backgroundColor = [UIColor blackColor];
    [self addSubview:bottomView];
    self.bottomView = bottomView;
    
    self.pageControl = [[UIPageControl alloc]initWithFrame: CGRectMake(CGRectGetWidth(bottomView.frame)*0.5-15, 0, 30, CGRectGetHeight(bottomView.frame))];
    self.pageControl.currentPageIndicatorTintColor = [UIColor whiteColor];
    self.pageControl.pageIndicatorTintColor = [UIColor grayColor];
    self.pageControl.hidden = YES;
    [bottomView addSubview:self.pageControl];
    
    
    UIButton *getMoneyBtn = [[UIButton alloc] initWithFrame:CGRectMake(5, 12, 30, 20)];
    [getMoneyBtn setTitle:@"充值" forState:UIControlStateNormal];
    [getMoneyBtn setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    [getMoneyBtn setBackgroundColor:[UIColor purpleColor]];
    [getMoneyBtn.titleLabel setFont:[UIFont systemFontOfSize:12]];
    [getMoneyBtn addTarget:self action:@selector(p_ClickGetMoneyBtn) forControlEvents:UIControlEventTouchUpInside];
    [bottomView addSubview:getMoneyBtn];
    
    UIImageView *ccbImage = [[UIImageView alloc] initWithFrame:CGRectMake(CGRectGetMaxX(getMoneyBtn.frame)+5, CGRectGetMinY(getMoneyBtn.frame), 20, 20)];
    ccbImage.image = [UIImage imageNamed:kHMD("Live_Red_ccb")];

    [bottomView addSubview:ccbImage];
    
    UILabel *qyParm_moneyLabel = [[UILabel alloc] initWithFrame:CGRectMake(CGRectGetMaxX(ccbImage.frame)+5, CGRectGetMinY(ccbImage.frame), 100, 20)];
    qyParm_moneyLabel.text = kHMD("999");

    qyParm_moneyLabel.textColor = [UIColor whiteColor];
    qyParm_moneyLabel.font = [UIFont systemFontOfSize:13];
    [bottomView addSubview:qyParm_moneyLabel];
    self.qyParm_moneyLabel = qyParm_moneyLabel;
    
    UIButton *qyParm_sendBtn = [[UIButton alloc] initWithFrame:CGRectMake(self.bottomView.frame.size.width-60, 2, 60, 40)];
    [qyParm_sendBtn setBackgroundColor:[UIColor orangeColor]];
    [qyParm_sendBtn setTitle:@"发送" forState:UIControlStateNormal];
    [qyParm_sendBtn setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    [qyParm_sendBtn addTarget:self action:@selector(p_ClickSendBtn) forControlEvents:UIControlEventTouchUpInside];
    [bottomView addSubview:qyParm_sendBtn];
    
    CGFloat itemW = SCREEN_WIDTH/4.0;
    CGFloat itemH = itemW*125/110.0;
    QYCLA_JPHorizontalLayout *layout = [[QYCLA_JPHorizontalLayout alloc] init];
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectMake(0, CGRectGetMinY(bottomView.frame)-1-2*itemH, SCREEN_WIDTH, 2*itemH) collectionViewLayout:layout];
    collectionView.delegate = self;
    collectionView.dataSource = self;
    collectionView.bounces = NO;
    [collectionView registerClass:[QYCLA_JPGiftCollectionViewCell class] forCellWithReuseIdentifier:cellID];
    collectionView.pagingEnabled = YES;
    [self addSubview:collectionView];
    self.collectionView = collectionView;
}

- (void)setDataArray:(NSArray *)dataArray {
    
    _dataArray = dataArray;

    self.pageControl.numberOfPages = (dataArray.count-1)/8+1;
    self.pageControl.currentPage = 0;
    self.pageControl.hidden =  !((dataArray.count-1)/8);
    
    [self.collectionView reloadData];
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    
    return self.dataArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_JPGiftCollectionViewCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:cellID forIndexPath:indexPath];
    
    if (indexPath.item < self.dataArray.count) {
        JPGiftCellModel *model = self.dataArray[indexPath.item];
        cell.model = model;
    }
    
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    
    if (indexPath.item < self.dataArray.count) {
        JPGiftCellModel *model = self.dataArray[indexPath.item];
        model.isSelected = !model.isSelected;
        if ([self.qyParm_preModel isEqual:model]) {
            [collectionView reloadData];
        }else {
            self.qyParm_preModel.isSelected = NO;
            [UIView performWithoutAnimation:^{
                [self.collectionView reloadSections:[NSIndexSet indexSetWithIndex:0]];
            }];

        }
        self.qyParm_preModel = model;
    }

}

- (void)scrollViewDidScroll:(UIScrollView *)scrollView {
    
    CGFloat x = scrollView.contentOffset.x;
    self.pageControl.currentPage = x/SCREEN_WIDTH+0.5;
}

- (void)p_ClickSendBtn {
    
    BOOL qyParm_isBack = NO;
    for (JPGiftCellModel *model in self.dataArray) {
        if (model.isSelected) {
            qyParm_isBack = YES;
            if ([self.delegate respondsToSelector:@selector(giftViewSendGiftInView:data:)]) {
                [self.delegate giftViewSendGiftInView:self data:model];
            }
        }
    }
    if (!qyParm_isBack) {
        kLog(@"没有选择礼物");
    }

}

- (void)p_ClickGetMoneyBtn {
    
    if ([self.delegate respondsToSelector:@selector(giftViewGetMoneyInView:)]) {
        [self.delegate giftViewGetMoneyInView:self];
    }
}



- (void)showGiftView {
    
    UIWindow *window = [UIApplication sharedApplication].keyWindow;
    [window addSubview:self];
    
    [UIView animateWithDuration:0.3 animations:^{
        self.frame = CGRectMake(0, 0, SCREEN_WIDTH, SCREEN_HEIGHT);
    }];

}

- (void)hiddenGiftView {
    
    [UIView animateWithDuration:0.3 animations:^{
        self.frame = CGRectMake(0, SCREEN_HEIGHT, SCREEN_WIDTH, SCREEN_HEIGHT);
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
}

- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    
    [self hiddenGiftView];
}

@end
