//
//  QYCLA_HS_MalTreasureListController.m
//  QYPUCT
//
//  Created by mac on 2023/10/4.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import "QYCLA_HS_MalTreasureListController.h"
#import "QYCLA_HS_MalTreasureListCell.h"
#import "QYCLA_BaseGiftChooseCountView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_EggInstructionView.h"
#import "QYCLA_XZTransparentPopView.h"
#import "LEEAlert.h"

@interface QYCLA_HS_MalTreasureListController ()<YZEBaseGiftFunctionViewDelegate, YZEBaseGiftChooseCountViewDelegate>

@property (nonatomic, strong)QYCLA_BaseGiftChooseCountView *qyParm_chooseCountView;
@property (nonatomic, copy) NSString *qyParm_select_gift_number;
@property (nonatomic, copy) NSString *qyParm_select_gift_id;
@property (nonatomic, weak) UIView *qyParm_menuHeadView;

@end

@implementation QYCLA_HS_MalTreasureListController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self configUI];
//    self.page = 1;
    self.qyParm_select_gift_number = @"1";
    [self requestData];
    
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(treasureGiftSwtich:) name:kHMD("qyParm_treasure_swtich_notify") object:nil];
}

- (void)treasureGiftSwtich:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    
    NSString *switch_mall = [NSString stringWithFormat:@"%@",[data objectForKey:@"switch_mall"]];
    
    if([switch_mall isEqualToString:@"Y"]){
        [self requestData];
    }
    
}

-(void)configUI{
    [self.view addSubview:self.collectionView];
    [self.collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.top.equalTo(self.view);
        make.bottom.offset(-kSafeAreaBottomHeight - kScaleWidth(40));
    }];
    
    [self.view addSubview:self.bottomView];
    [self.bottomView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.bottom.equalTo(self.view);
        make.top.equalTo(self.collectionView.mas_bottom);
    }];
    
    [self.bottomView qyFunc_updateCoin];
}

- (void)showMenuView:(NSString *)showStr showImage:(UIImage *)qyParm_img loginBlock:(void (^)(void))block{
    CGSize size = [showStr qyFunc_sizeWithFont:kGlobelRegularFont(10)];
    CGFloat width = size.width+kScaleWidth(15);


    
    if (!self.qyParm_menuHeadView) {
        UIView *headVIew = [UIView new];
        UIImageView *topheadImg = [UIImageView qyFunc_markImageByName:kHMD("gift_top_bg")];
        topheadImg.userInteractionEnabled = YES;
        [topheadImg addGestureRecognizer:[[UIGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
            if (block) {
                block();
            }
        }]];

        self.qyParm_menuHeadView = headVIew;
        [headVIew addSubview:topheadImg];
        topheadImg.whc_Size(kScaleWidth(351), kScaleWidth(36)).whc_Center(0, 0);
        CGFloat heig = kScaleWidth(36+14);
        headVIew.frame = CGRectMake(0, 0, kWidth, heig);
        UIButton *rightBtn = [UIButton new];
        [rightBtn setImage:kIMAGEMake(kHMD("home_right_wenhao")) forState:UIControlStateNormal];
        [headVIew addSubview:rightBtn];
        rightBtn.whc_SizeWH(kScaleWidth(12)).whc_CenterY(0).whc_RightSpace(kScaleWidth(29));
        rightBtn.hidden = true;
        rightBtn.tag = 9999;
        
        UILabel *lab1 = [UILabel newLabByColor:kWhiteColor font:kGlobelRegularFont(12)];
        [headVIew addSubview:lab1];
        lab1.tag = 23;
        lab1.whc_Center(0, 0);
        [self.view addSubview:self.qyParm_menuHeadView];
    }
    self.qyParm_menuHeadView.alpha = 1;

    UIButton *but1 = [self.qyParm_menuHeadView viewWithTag:9999];
    [but1 removeAllBlocksForControlEvents:UIControlEventTouchUpInside];
    [but1 addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        if (block) {
            block();
        }
    }];

    if (qyParm_img) {
        but1.hidden = false;
    }else{
        but1.hidden = true;
    }
    UILabel *lab1 = [self.qyParm_menuHeadView viewWithTag:23];
    lab1.text = showStr;
    
}

-(void)requestData{
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];

    parameters[kHMD("is_all")] = @"N";

    parameters[kHMD("time")] = @"0";

    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/gift/treasureList") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *data = [responseObject valueForKey:@"d"];


        NSArray *list = [data valueForKey:@"gift"];

        NSArray *dataArr = [NSArray yy_modelArrayWithClass:[QYCLA_BaseGiftDetailModel class] json:[list yy_modelToJSONString]];
        
        self.dataArray = [[NSMutableArray alloc] initWithArray:dataArr];
        
        [self.collectionView reloadData];
        if (self.dataArray.count > 0) {
            self.collectionView.backgroundView = nil;
        }else{
            self.collectionView.backgroundView = self.emptyView;
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{

    } showLoading:NO];
}


- (UIView *)listView{
    return self.view;
}

-(NSString *)getEmptyText{
    return @"哎呀，一个宝箱都没有哦～";
}

- (void)qyFunc_sendGift{
    
    QYCLA_BaseGiftDetailModel *detailModel = [self.dataArray objectAtIndex:self.selectIndex];
    
    if (!self.qyParm_select_gift_id.isNotBlank) {
        [Toast showTipsViewWithString:@"请选择您想要赠送的礼物~"];
        return;
    }
    
    NSInteger coin = [detailModel.gift_coin integerValue];
    NSInteger number = [self.qyParm_select_gift_number integerValue];
    NSInteger qyParm_selfCoin = [[QYCLA_UserDefaults qyFunc_getUserModel].user_coin integerValue];
    if (qyParm_selfCoin < coin * number) {
        [QYCLA_YZEGlobalTool qyFunc_gotoRechargeWithTitle:@"余额不足,请充值" message:@"" cancelHandler:^{
        } sureHandler:^{
            [self.bottomView qyFunc_recharge];
        }];
        return;
    }
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    
    parameters[kHMD("gift_id")] = self.qyParm_select_gift_id;
    
    parameters[kHMD("user_ids")] = [QYCLA_UserDefaults qyFunc_getUserModel].user_id;
    
    parameters[@"client_send_flg"] = @"Y";
    parameters[kHMD("gift_number")] = @([self.qyParm_select_gift_number integerValue]);
    parameters[@"category"] = detailModel.gift_id;
    
    if([detailModel.goods_category isEqualToString:@"treasure"]){//宝箱
        [self.bottomView qyFunc_showLoadingOnSendBtn];
    }
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/treasure/open") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *data = [responseObject valueForKey:@"d"];


//        if ([data objectForKey:kPushData]) {
//
//            [[QYCLA_YZEUIKit sharedInstance] sendLocalIMData:[data objectForKey:kPushData] groupId:self.qyParm_public_chat_room_id];
//
//        }
        
        NSArray *reward_list = [data valueForKey:kHMD("gift_list")];


        if (reward_list.count > 0) {
            QYCLA_XZTransparentPopView *popView = [[QYCLA_XZTransparentPopView alloc] init];
            
            popView.qyParm_title_img_url = data[kHMD("title_img_url")];

            popView.qyParm_btn_img_url = data[kHMD("btn_img_url")];

            popView.qyParm_btn_href = data[kHMD("btn_href")];

            NSMutableArray *listArr = [NSMutableArray array];
            for (NSMutableDictionary *dic in reward_list) {
                XTransparentModel *xModel = [XTransparentModel new];
                xModel.name = dic[kHMD("gift_name")];
                xModel.icon = dic[kHMD("gift_logo")];
                xModel.number = dic[kHMD("gift_number")];
                [listArr addObject:xModel];
            }
            
            [popView setModelData:listArr];
            
            [LEEAlert alert].config
            .LeeBackGroundColor([UIColor clearColor])
            .LeeHeaderColor([UIColor clearColor])
            .LeeAddCustomView(^(LEECustomView *custom) {
                custom.view = popView;
            })
            .LeeMaxWidth(popView.width)
            .LeeClickBackgroundClose(true)
            .LeeClickHeaderClose(true)
            .LeeShow();
            
            popView.touchBlock = ^{
                [LEEAlert closeWithCompletionBlock:nil];
            };
        }
        
        NSString *user_coin = [NSString stringWithFormat:@"%@", [data valueForKey:@"user_coin"]];
        
        NSString *user_score = [NSString stringWithFormat:@"%@", [data valueForKey:@"user_score"]];
        
        NSString *rich_exp = [NSString stringWithFormat:@"%@", [data valueForKey:@"rich_exp"]];
        
        NSString *charm_exp = [NSString stringWithFormat:@"%@", [data valueForKey:@"charm_exp"]];
        
        
        QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
        qyParm_userModel.user_coin = user_coin;
        qyParm_userModel.user_score = user_score;
        [QYCLA_UserDefaults qyFunc_storeUserModel:qyParm_userModel];
        
        [self.bottomView qyFunc_updateCoin];
        
//        QYCLA_BaseGiftDetailModel *qyParm_detailModel = [[QYCLA_BaseGiftDetailModel alloc] init];
//        qyParm_detailModel.charm_exp = charm_exp;
//        qyParm_detailModel.rich_exp = rich_exp;
//
//
//        QYCLA_BaseGiftDetailModel *selectModel = detailModel;
//
//        qyParm_detailModel.gift_number = [parameters valueForKey:kHMD("gift_number")];
//
//
//        qyParm_detailModel.gift_id = selectModel.gift_id;
//        qyParm_detailModel.gift_logo = selectModel.gift_logo;
//        qyParm_detailModel.gift_name = selectModel.gift_name;
//        qyParm_detailModel.gift_coin = selectModel.gift_coin;
//
//
//        if (self.qyParm_sendGiftSuccessHandler) {
//            self.qyParm_sendGiftSuccessHandler(qyParm_detailModel);
//        }
//
//        [self qyFunc_getPackData];
        
      
    } otherCodeHandler:^(id  _Nonnull responseObject) {
      
    } qyFiaHandler:^(NSError * _Nonnull error) {
       
    } qyParm_endRefresh:^{
        if([detailModel.goods_category isEqualToString:@"treasure"]){//宝箱
            [self.bottomView qyFunc_removeLoadingOnSendBtn];
        }
    } showLoading:false];
}

#pragma mark---YZEBaseGiftFunctionViewDelegate
- (void)qyFunc_didTouchToSendGiftWithFunctionView:(QYCLA_BaseGiftFunctionView *)qyParm_functionView {
    
    [self qyFunc_sendGift];
    
}

- (void)qyFunc_didChangeGiftCountWithFunctionView:(NSString *)qyParm_giftCount{
    self.qyParm_select_gift_number = qyParm_giftCount;
}


- (void)qyFunc_didTouchToChooseCountWithFunctionView:(QYCLA_BaseGiftFunctionView *)qyParm_functionView {
    
    CGFloat x = qyParm_functionView.qyParm_chooseButton.centerX;
    
    CGRect chooseF = [qyParm_functionView.qyParm_chooseButton convertRect:qyParm_functionView.qyParm_chooseButton.frame toView:self.view];
    
    [self.qyParm_chooseCountView qyFunc_showViewWithPoint:CGPointMake(x, chooseF.origin.y - kScaleWidth(30))];
    
    [self qyFunc_didBackWithFunctionView:false];
    
}

- (void)qyFunc_didBackWithFunctionView:(BOOL)showCount{
//    if (showCount) {
//        [self hideExpressionWallView];
//    }else{
//        [self.qyParm_detailView qyFunc_hidePrompt:^{
//        }];
//        [self.qyParm_packView qyFunc_hidePrompt:nil];
//
//        [self.qyParm_oneClickGiveView.qyParm_packView qyFunc_hidePrompt:nil];
//    }
    [self qyFunc_hidePrompt:^{
        
    }];
}

- (void)qyFunc_hidePrompt :(void (^)(void))block{
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.02 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        if (self.qyParm_menuHeadView != nil) {
            [UIView animateWithDuration:0.1 animations:^{
                self.qyParm_menuHeadView.alpha = 0;
            }completion:^(BOOL finished) {
            }];
        }
        if (block) {
            block();
        }
    });
}

- (void)qyFunc_eggInstruction:(NSString *)ruleUrl {
    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    QYCLA_EggInstructionView *instructionView = [[QYCLA_EggInstructionView alloc] initWithFrame:vc.view.bounds];
    instructionView.qyParm_isBox = true;
    [instructionView qyFunc_setInstructionUrl:[ruleUrl qyFunc_returnWebUrlForKiwi]];
    [vc.view addSubview:instructionView];
}

#pragma mark---YZEBaseGiftChooseCountViewDelegate
- (void)qyFunc_chooseCountViewDidSelectRowAtIndex:(NSInteger)index {
    
    
    YZEBaseGiftChooseCountModel *model = self.qyParm_chooseCountView.dataSourceArray[index];
    
    [self.bottomView qyFunc_updateCount:model.count];
    
    self.qyParm_select_gift_number = model.count;
}

#pragma mark---UICollectionViewDelegate
- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath{
//    if (self.cate == HSDecorationCateEntrance || self.cate == HSDecorationCateHold) {
//        return CGSizeMake((kWidth - kScaleWidth(12 * 2 + 7)) / 2.0, kScaleWidth(162));
//    }else{
        return CGSizeMake((kWidth - kScaleWidth(12 * 2 + 7)) / 2.0 - 0.001, kScaleWidth(172));
//    }
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_HS_MalTreasureListCell *cell;
    cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"QYCLA_HS_MalTreasureListCell" forIndexPath:indexPath];
    cell.model = self.dataArray[indexPath.row];
    
    return cell;
}

-(void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    
//    if (self.selectIndex == indexPath.row) {
//        return;
//    }
    
    QYCLA_BaseGiftDetailModel *model = [self.dataArray objectAtIndex:self.selectIndex];
    model.isSelect = NO;
    [self.dataArray replaceObjectAtIndex:self.selectIndex withObject:model];
    
    QYCLA_BaseGiftDetailModel *currentModel = self.dataArray[indexPath.row];
    currentModel.isSelect = YES;
    [self.dataArray replaceObjectAtIndex:indexPath.row withObject:currentModel];
    
    
    NSIndexPath *deIndexPath = [NSIndexPath indexPathForRow:self.selectIndex inSection:0];
    [self.collectionView reloadItemsAtIndexPaths:@[deIndexPath, indexPath]];
    self.selectIndex = indexPath.row;
    self.qyParm_select_gift_id = currentModel.gift_id;

    NSString *hour = [NSString stringWithFormat:@"%@",currentModel.title_show];
    MJWeakSelf;
    [self showMenuView:hour showImage:currentModel.title_rule_url.isNotBlank?[QYCLA_Image qyFunc_imageNamed:kHMD("gift_box_icon_rule")]:nil loginBlock:^{


        if (currentModel.title_rule_url.isNotBlank) {
            [weakSelf qyFunc_hidePrompt:^{}];
            [weakSelf qyFunc_eggInstruction:currentModel.title_rule_url];
        }
    }];
//    self.bottomView.model = currentModel;
//    if (_delegate && [_delegate respondsToSelector:@selector(didSelectItem:category:)]) {
//        [_delegate didSelectItem:currentModel category:currentModel.cate];
//    }
}

-(UICollectionView *)collectionView{
    if (!_collectionView) {
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
        layout.itemSize = CGSizeMake((kWidth - kScaleWidth(12 * 2 + 7)) / 2.0 - 0.001, kScaleWidth(172));
        layout.minimumInteritemSpacing = kScaleWidth(7);
        layout.minimumLineSpacing = kScaleWidth(16);
        layout.sectionInset = UIEdgeInsetsMake(kScaleWidth(14), kScaleWidth(12), kScaleWidth(14), kScaleWidth(12.0));
        
        
        UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
        collectionView.contentInset = UIEdgeInsetsMake(0, 0, kSafeAreaBottomHeight + kScaleWidth(10), 0);
        collectionView.dataSource = self;
        collectionView.delegate = self;
        collectionView.backgroundColor = kBackgroundColor;
        [collectionView qyFunc_contentInsetAdjustmentBehavior];
        [collectionView registerClass:[QYCLA_HS_MalTreasureListCell class] forCellWithReuseIdentifier:@"QYCLA_HS_MalTreasureListCell"];

        _collectionView = collectionView;
    }
    return _collectionView;
}

-(QYCLA_BaseGiftFunctionView *)bottomView{
    if (!_bottomView) {
        _bottomView = [QYCLA_BaseGiftFunctionView new];
        _bottomView.delegate = self;
        _bottomView.backgroundColor = kRGBColor(0x05001A, 1);
    }
    return _bottomView;
}

-(NSMutableArray *)dataArray{
    if (!_dataArray) {
        _dataArray = [NSMutableArray array];
    }
    return _dataArray;
}

-(UIView *)emptyView{
    if (!_emptyView) {
        _emptyView = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, kWidth, kHeight - kScaleWidth(30.0) - kScaleWidth(186.0) - kNavigationBarHeight)];
        _emptyView.backgroundColor = kBackgroundColor;
        
        UIImageView *image_empty = [UIImageView new];
        image_empty.image = kListImage;
        
        UILabel *label_empty = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(14.0)];
        label_empty.numberOfLines = 2;
        label_empty.textAlignment = NSTextAlignmentCenter;
        label_empty.text = [self getEmptyText];
        
        [_emptyView addSubview:image_empty];
        [_emptyView addSubview:label_empty];
        
        [image_empty mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(_emptyView).offset(kScaleWidth(120.0));
            make.centerX.equalTo(_emptyView);
            make.width.offset(kScaleWidth(140.0));
            make.height.offset(kScaleWidth(122.0));
        }];
        
        [label_empty mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(image_empty.mas_bottom).offset(kScaleWidth(12.0));
            make.centerX.equalTo(_emptyView);
        }];
    }
    return _emptyView;;
}

- (QYCLA_BaseGiftChooseCountView *)qyParm_chooseCountView {
    
    if (!_qyParm_chooseCountView) {
        _qyParm_chooseCountView = [[QYCLA_BaseGiftChooseCountView alloc] initWithFrame:self.view.bounds];
        _qyParm_chooseCountView.delegate = self;
        [self.view addSubview:_qyParm_chooseCountView];
    }
    return _qyParm_chooseCountView;
}

@end
