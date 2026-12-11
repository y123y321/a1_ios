#define ITEM_HEIGHE   kScaleWidth(100)
#define LINE_SPACE   kScaleWidth(3)


#import "QYCLA_GiftExpressionWallView.h"
#import "WHC_AutoLayout.h"
#import "UITextView+XZTextView.h"


#import "QYCLA_BaseGiftModel.h"
#import "QYCLA_BaseGiftDetailCell.h"
#import "QYCLA_YCMenuView.h"

@interface QYCLA_GiftExpressionWallView ()<UICollectionViewDataSource, UICollectionViewDelegate>
@property (nonatomic, weak) UICollectionView *collectionView;

@property (nonatomic, strong) QYCLA_YCMenuView *qyParm_menuView;

@end
static NSString *const reuseId = @"QYCLA_BaseGiftDetailCell";

@implementation QYCLA_GiftExpressionWallView


- (instancetype)init {
    
    if (self = [super init]) {
        [self qyFunc_setUpView];
        
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    self.backgroundColor = kRGBColor(0x05001A, 1);
        
    UITextView *textView = [UITextView new];
    [self addSubview:textView];
    [textView setTextColor:[UIColor whiteColor]];
    [textView setFont:kGlobelRegularFont(12)];
    textView.layer.cornerRadius = 3;
    textView.placeholder = @"输入对Ta想说的话";
    textView.qyParm_limitLength = @12;
    textView.qyParm_placeholderAlignment = NSTextAlignmentLeft;
    textView.backgroundColor = kRGBColor(0xFFFFFF, 0.1);
    self.textView = textView;
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
    layout.itemSize = CGSizeMake(kScaleWidth(84), ITEM_HEIGHE);
    layout.minimumInteritemSpacing = 0;
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectMake(kMargin15, kScaleWidth(40), kScaleWidth(84), ITEM_HEIGHE) collectionViewLayout:layout];
    [collectionView registerClass:[QYCLA_BaseGiftDetailCell class] forCellWithReuseIdentifier:reuseId];
    collectionView.backgroundColor = [UIColor clearColor];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.showsHorizontalScrollIndicator = NO;
    collectionView.bounces = YES;
    [self addSubview:collectionView];
    self.collectionView = collectionView;
    
    UILabel *lab = [UILabel new];
    [self addSubview:lab];
    [lab setTextColor:[UIColor whiteColor]];
    [lab setFont:kGlobelRegularFont(14)];
    self.needPriceLabel = lab;

    
    textView.whc_LeftSpaceToView(12, collectionView).whc_RightSpace(kMargin16).whc_Height(ITEM_HEIGHE).whc_TopSpace(kScaleWidth(44));
    collectionView.whc_LeftSpace(kMargin15).whc_BottomSpaceEqualView(textView).whc_Size(kScaleWidth(84), ITEM_HEIGHE);
    lab.whc_RightSpace(kMargin16).whc_TopSpace(0).whc_Height(kScaleWidth(45));
    UILabel *line = [UILabel new];
    [line setBackgroundColor:kBackgroundColor];
    [self addSubview:line];
    line.whc_TopSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(0.2);
    
    
}

- (void)setDataText:(NSString *)dataText{
    [self.textView setDataText:dataText];
}


- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    if (!self.model) {
        return 0;
    }
    return 1;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_BaseGiftDetailCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:reuseId forIndexPath:indexPath];
    [cell qyFunc_setCellDataWithModel:self.model];
    return cell;
}
- (void)setModel:(QYCLA_BaseGiftDetailModel *)model{
    _model = model;

    [self.collectionView reloadData];
    MJWeakSelf;
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{

        QYCLA_BaseGiftDetailCell *cell = (QYCLA_BaseGiftDetailCell *)[weakSelf.collectionView cellForItemAtIndexPath:[NSIndexPath indexPathForRow:0 inSection:0]];
        int day = ceil(model.gift_love_wall_show_hour.intValue / 24.0);
        NSString *hour = [NSString stringWithFormat:@"表白墙展示%d天",day];
        YCMenuAction *action1 = [YCMenuAction actionWithTitle:hour image:nil handler:^(YCMenuAction *action) {
        }];
        if (weakSelf.qyParm_menuView != nil) {
            [weakSelf.qyParm_menuView removeFromSuperview];
        }
        weakSelf.qyParm_menuView = [QYCLA_YCMenuView menuWithActions:@[action1] width:kScaleWidth(84) relyonView:cell.contentView];
        weakSelf.qyParm_menuView.qyParm_menuColor = kColor(0xFDDF16);
        weakSelf.qyParm_menuView.qyParm_menuCellHeight = kScaleWidth(23);
        weakSelf.qyParm_menuView.qyParm_dismissOnselected = NO;
        weakSelf.qyParm_menuView.qyParm_textFont = kGlobelRegularFont(10);
        weakSelf.qyParm_menuView.textColor = kColor(0x2b273a);
        weakSelf.qyParm_menuView.qyParm_cornerRaius = kScaleWidth(5);
        [weakSelf addSubview:weakSelf.qyParm_menuView];
        weakSelf.qyParm_menuView.whc_LeftSpace(kMargin15).whc_TopSpace(kMargin16);
        weakSelf.qyParm_menuView.alpha = 1.0f;
        [weakSelf.qyParm_menuView reloadData];
    });
}



@end

 








