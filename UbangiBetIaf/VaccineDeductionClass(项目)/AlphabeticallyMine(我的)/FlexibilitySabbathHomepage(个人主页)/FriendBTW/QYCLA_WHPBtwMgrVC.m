
#import "QYCLA_WHPBtwMgrVC.h"
#import "UIViewController+Extension.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_WHomePageBtwCell.h"
#import "QYCLA_WHPBtwDetailView.h"
#import "QYCLA_WHPBtwAddVC.h"
#import "QYCLA_WHPBtwMgrModel.h"
#import <LEEAlert.h>


@interface QYCLA_WHPBtwMgrVC ()<UICollectionViewDelegate,UICollectionViewDataSource,UIGestureRecognizerDelegate,BtwCellDelegate>

@property(nonatomic, strong) UICollectionView *collectionView;


@property(nonatomic, assign) BOOL isEdit;
@property(nonatomic, assign) BOOL editUpload;
@end

@implementation QYCLA_WHPBtwMgrVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kWhiteColor;
    self.gk_navTitle = @"亲密关系";
    [self setupUI];
    self.gk_navBackgroundColor = [UIColor clearColor];


    UIBarButtonItem *recordItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(qyFunc_exchangeRecord) image:kHMD("home_right_wenhao_black")];
    self.gk_navRightBarButtonItem = recordItem;
    
    UIBarButtonItem *backItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(back) resourceImage:[UIImage backNavBlackStr]];;
    self.gk_navLeftBarButtonItem = backItem;
}

- (void)back {
    [self dismissViewControllerAnimated:true completion:nil];
}

- (void)qyFunc_exchangeRecord {
    [KBtwTool pushRule];
}

- (void)setupUI {

    
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.scrollDirection = UICollectionViewScrollDirectionVertical;
    layout.itemSize = CGSizeMake(kScaleWidth(120), kScaleWidth(163+12));
    layout.minimumInteritemSpacing = 0;
    layout.minimumLineSpacing = 0;
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectMake(0, 0, kWidth , kHeight - kNavigationBarHeight) collectionViewLayout:layout];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.showsHorizontalScrollIndicator = NO;
    [collectionView registerClass:[QYCLA_WHomePageBtwCell class] forCellWithReuseIdentifier:kHMD("WHomePageSkillCell")];
    collectionView.backgroundColor = [UIColor clearColor];
    collectionView.contentInset = UIEdgeInsetsMake(0, kScaleWidth(4), kScaleWidth(80), kScaleWidth(8));
    self.collectionView = collectionView;
    [self.view addSubview:collectionView];
    collectionView.whc_TopSpace(kScaleWidth(6)).whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(0);

    UIButton *edbtn = [UIButton newBtnByPram:kWhiteColor font:kGlobelMediumFont(14) title:@"编辑"];
    [self.view addSubview:edbtn];
    edbtn.backgroundColor = kThemeColor;
    edbtn.layer.cornerRadius = kScaleWidth(20);
    [edbtn addTarget:self action:@selector(touchEdit:) forControlEvents:UIControlEventTouchUpInside];
    edbtn.whc_Size(kScaleWidth(240), kScaleWidth(40)).whc_CenterX(0).whc_BottomSpace(kScaleWidth(25));
    
    
    
    UILongPressGestureRecognizer *longPresssGes = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(longPressMethod:)];
    longPresssGes.delegate = self;
    [collectionView addGestureRecognizer:longPresssGes];

    if (![self.user.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
        [edbtn setTitle:@"与Ta结成关系" forState:UIControlStateNormal];

        if (![KBtwTool.has_relation isEqualToString:@"N"]) {

            edbtn.hidden = true;
        }
    }
}

- (BOOL)gestureRecognizerShouldBegin:(UIGestureRecognizer *)gestureRecognizer{
    return self.isEdit;
}

- (void)touchEdit:(UIButton *)sender {
    if (![self.user.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
        QYCLA_WHPBtwAddVC *vc = [QYCLA_WHPBtwAddVC new];
        vc.user = self.user;
        [self.navigationController pushViewController:vc animated:true];
    }else{
        sender.selected = !sender.selected;
        self.isEdit = sender.selected;
        [self.collectionView reloadData];
        [sender setTitle:sender.selected?@"完成":@"编辑" forState:UIControlStateNormal];
        if (sender.selected) {
            [Toast showTipsViewWithString:@"长按拖拽可改变关系显示排序"];
        }else{
            
            if (self.editUpload) {
                NSMutableArray *ar1 = [NSMutableArray new];

                for (QYCLA_WHPBtwInfoModel *model in self.dataArr) {
                    NSMutableDictionary *dic = [NSMutableDictionary dictionary];
                    [dic setObject:model.user_intimacy_id forKey:kHMD("relation_id")];

                    [dic setObject:[model.user_intimacy_user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]?kHMD("user"):kHMD("to_user") forKey:kHMD("relation_type")];

                    [ar1 addObject:dic];
                }
                
                [QYCLA_CommonRequestManager qyFunc_btwUpdateIntSortWithParameters:@{kHMD("relation_lists"):[ar1 yy_modelToJSONString]} qySucHandler:^(id  _Nonnull responseObject) {

                    [QYCLA_MGJRouter openURL:kHMD("qyFunc_jcgxReload")];

                }];
                self.editUpload = false;
            }
            
        }
    }
}

- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataArr.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {

    QYCLA_WHomePageBtwCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("WHomePageSkillCell") forIndexPath:indexPath];
    cell.delegate = self;
    cell.isEdit = self.isEdit;
    cell.infoModel = self.dataArr[indexPath.row];
    cell.index = indexPath.row;
    
    
    return cell;
}


- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    QYCLA_WHPBtwInfoModel *omd = self.dataArr[indexPath.row];
    if ([self.user.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {

        QYCLA_WHPBtwDetailView *view = [QYCLA_WHPBtwDetailView new];
        view.infoModel = omd;
        [QYCLA_YZEGlobalTool qyFunc_showAlertCenterCustomView:view isClickClose:true];
    
        MJWeakSelf
        [view setJcBlock:^{
            [LEEAlert closeWithCompletionBlock:^{
                [KBtwTool btwShowJCView:omd :^{
                    [weakSelf.dataArr removeObject:omd];
                    [weakSelf.collectionView reloadData];
                }];
            }];
        }];
        [view setEditBlock:^{
            [LEEAlert closeWithCompletionBlock:^{
                [KBtwTool btwShowEditView:omd :^(NSString * _Nonnull dec) {
                    omd.user_intimacy_declaration = dec;
                    [weakSelf.collectionView reloadData];
                }];
            }];
        }];

    }else{
        [KBtwTool pushSpace:omd.user_intimacy_id];
    }

}


- (void)cellClickDelete:(NSInteger)row{
    QYCLA_WHPBtwInfoModel *model = self.dataArr[row];
    MJWeakSelf
    [KBtwTool btwShowJCView:model :^{
        [weakSelf.dataArr removeObject:model];
        [weakSelf.collectionView reloadData];
    }];
    
}




- (CGFloat)qyFunc_getHeight{
    return kScaleWidth(445 + 15)- kNoStatusNavigationBarHeight + MIN(kSafeAreaBottomHeight, 10);
}

- (void)dealloc{
}


- (void)longPressMethod:(UILongPressGestureRecognizer *)longPressGes {
    switch (longPressGes.state) {
            
        case UIGestureRecognizerStateBegan: {
            
            NSIndexPath *indexPath = [self.collectionView indexPathForItemAtPoint:[longPressGes locationInView:self.collectionView]];
            if (nil == indexPath) {
                break;
            }
            NSLog(@"%@",indexPath);
            [self.collectionView beginInteractiveMovementForItemAtIndexPath:indexPath];
        }
            break;
            
        case UIGestureRecognizerStateChanged:
            [self.collectionView updateInteractiveMovementTargetPosition:[longPressGes locationInView:self.collectionView]];
            break;
            
        case UIGestureRecognizerStateEnded:
            [self.collectionView endInteractiveMovement];
            break;
        default:
            [self.collectionView cancelInteractiveMovement];
            break;
    }
}
- (void)collectionView:(UICollectionView *)collectionView moveItemAtIndexPath:(NSIndexPath *)sourceIndexPath toIndexPath:(NSIndexPath *)destinationIndexPath {
    NSDictionary *dic = self.dataArr[sourceIndexPath.row];
    [self.dataArr removeObject:dic];
    [self.dataArr insertObject:dic atIndex:destinationIndexPath.row];
    
    self.editUpload = true;
}



- (NSMutableArray *)dataArr{
    if (!_dataArr) {
        _dataArr = [NSMutableArray array];
    }
    return _dataArr;
}
@end
