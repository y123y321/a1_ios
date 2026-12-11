//
//  TFBtwAllSubViewController.m
//  QYPUCT
//
//  Created by panda on 5/11/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import "TFBtwAllSubViewController.h"
#import "TFBtwRelationView.h"
#import "HistoryCollectionViewFlowLayout.h"
#import "TFBtwEffecCollectionViewCell.h"
#import "TFBtwIconCollectionViewCell.h"
#import "LeveLModel.h"

@interface TFBtwAllSubViewController ()<UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout>
@property (nonatomic,strong) UIScrollView *scrollView;


@property (nonatomic,strong) UIImageView *iconImg;

@property (nonatomic,strong) UILabel *relationDes;

@property (nonatomic,strong) TFBtwRelationView *relationView;

@property (nonatomic,strong) NSMutableArray *effectArray;
@property (nonatomic,strong) UICollectionView *effectCollectionView;

@property (nonatomic,strong) NSMutableArray *iconArray;
@property (nonatomic,strong) UICollectionView *iconCollectionView;

@end

@implementation TFBtwAllSubViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kColor(0x26221F);
    self.effectArray = [[NSMutableArray alloc] init];
    self.iconArray = [NSMutableArray array];
    
    [self initView];
    [self requestData];
    [self requestCategoryById];
}


-(void)initView{
    
    self.iconImg = [[UIImageView alloc] init];
    self.iconImg.contentMode = UIViewContentModeScaleAspectFit;
    [self.scrollView addSubview:self.iconImg];
    [self.iconImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.width.offset(kScaleWidth(220));
        make.top.offset(kScaleWidth(10));
        make.centerX.offset(0);
    }];
    
    UIImageView *img = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("titile_notity_top_bg_light"))];
    [self.scrollView addSubview:img];
    [img mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.height.offset(kScaleWidth(200));
        make.center.equalTo(self.iconImg);
    }];
    [img.layer addAnimation:[QYCLA_YZEGlobalTool qyFunc_backRoteAnimation] forKey:@""];
    
    [self.scrollView bringSubviewToFront:self.iconImg];
    
    [self.scrollView addSubview:self.relationView];
    [self.relationView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.offset(kScaleWidth(0));
        make.left.right.centerX.offset(0);
        make.top.equalTo(self.iconImg.mas_bottom).offset(kScaleWidth(4));
    }];
    
    UIImageView *rewardImg = [[UIImageView alloc] initWithFrame:CGRectMake(0, 0, kWidth-kScaleWidth(16), kScaleWidth(500))];
    rewardImg.image = [[UIImage imageNamed:@"btw_relation_reward_bg"] qyFunc_defaultCapInsetsResizableImage];
    rewardImg.contentMode = UIViewContentModeTop;
    
    [self.scrollView addSubview:rewardImg];
    [rewardImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(8));
        make.right.offset(-kScaleWidth(8));
        make.top.equalTo(self.relationView.mas_bottom).offset(kScaleWidth(10));
        make.bottom.equalTo(self.scrollView);
        make.height.offset(kScaleWidth(500));
    }];
    
    UILabel *lab = [UILabel newLabByColor:kColor(0xF1CD94) font:kGlobelMediumFont(13)];
    lab.text = @"进场特效";
    [rewardImg addSubview:lab];
    [lab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kScaleWidth(34));
        make.left.offset(kScaleWidth(16));
        make.height.offset(kScaleWidth(18));
    }];
    
    [rewardImg addSubview:self.effectCollectionView];
    [self.effectCollectionView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(rewardImg);
        make.top.equalTo(lab.mas_bottom).offset(kScaleWidth(10));
        make.height.offset(kScaleWidth(100));
    }];
    
    UILabel *relationTitle = [UILabel newLabByColor:kColor(0xF1CD94) font:kGlobelMediumFont(13)];
    relationTitle.text = @"亲密关系说明";
    [rewardImg addSubview:relationTitle];
    [relationTitle mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.effectCollectionView.mas_bottom).offset(kScaleWidth(10));
        make.left.equalTo(lab);
        make.height.offset(kScaleWidth(18));
    }];
    
    self.relationDes = [UILabel newLabByColor:kColor(0x8C7255) font:kGlobelMediumFont(12)];
    self.relationDes.numberOfLines = 0;
    self.relationDes.text = @"1、亲密关系仅能通过拍卖获得，相同用户双方可重复拍相同关系，从而提升关系等级，解锁更多专属标识；\n 2、亲密关系具有时效性，关系";
    [rewardImg addSubview:self.relationDes];
    [self.relationDes mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(relationTitle.mas_bottom).offset(kScaleWidth(10));
        make.left.equalTo(lab);
        make.right.offset(-kScaleWidth(16));
    }];
    
    UILabel *relationIcon = [UILabel newLabByColor:kColor(0xF1CD94) font:kGlobelMediumFont(13)];
    relationIcon.text = @"亲密关系图标";
    [rewardImg addSubview:relationIcon];
    [relationIcon mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.relationDes.mas_bottom).offset(kScaleWidth(20));
        make.left.equalTo(lab);
        make.height.offset(kScaleWidth(18));
    }];
    
    [rewardImg addSubview:self.iconCollectionView];
    [self.iconCollectionView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(rewardImg);
        make.top.equalTo(relationIcon.mas_bottom).offset(kScaleWidth(4));
        make.height.offset(kScaleWidth(60));
    }];
}

-(void)requestData{
    NSMutableDictionary *dic = [NSMutableDictionary dictionary];
    [dic setValue:self.cateModel.intimacy_category_id forKey:@"intimacy_category_id"];
    [dic setValue:self.user.user_id forKey:@"to_user_id"];
    
    kWeakObj(self)
    [[RequestManager shareInstance] qyFunc_requestWithPath:@"user/user/getUserIntimacyListDistinctTop" pamameters:dic qySucHandler:^(id  _Nonnull responseObject) {
        
        kStrongObj(self)
        NSDictionary *dicD = [NSDictionary dictionaryWithDictionary:responseObject[@"d"]];
        NSArray *arr = [NSArray yy_modelArrayWithClass:[TFBtwRelationModel class] json:[dicD valueForKey:@"list"]];
        
        TFBtwRelationModel * model = arr.firstObject;
        
        if (model.user_intimacys.count >0) {
            [self.relationView initData:model cateModel:self.cateModel user:self.user];
            if (model.user_intimacys.count > 1) {
                [self.relationView mas_remakeConstraints:^(MASConstraintMaker *make) {
                    make.height.offset(kScaleWidth(160));
                    make.left.right.centerX.offset(0);
                    make.top.equalTo(self.iconImg.mas_bottom).offset(kScaleWidth(4));
                }];
            }else{
                [self.relationView mas_remakeConstraints:^(MASConstraintMaker *make) {
                    make.height.offset(kScaleWidth(120));
                    make.left.right.centerX.offset(0);
                    make.top.equalTo(self.iconImg.mas_bottom).offset(kScaleWidth(4));
                }];
            }
        }else{
            [self.relationView mas_remakeConstraints:^(MASConstraintMaker *make) {
                make.height.offset(kScaleWidth(0));
                make.left.right.centerX.offset(0);
                make.top.equalTo(self.iconImg.mas_bottom).offset(kScaleWidth(4));
            }];
        }
        
        [self.scrollView.mj_header endRefreshing];

    } qyFiaHandler:^(NSError * _Nonnull error) {
        kStrongObj(self)
        [self.scrollView.mj_header endRefreshing];
    }];
}

-(void)requestCategoryById{
    
    NSMutableDictionary *dic = [NSMutableDictionary dictionary];
    [dic setValue:self.cateModel.intimacy_category_id forKey:@"intimacy_category_id"];
//    [dic setValue:self.user.user_id forKey:@"to_user_id"];
    kWeakObj(self)
    [[RequestManager shareInstance] qyFunc_requestWithPath:@"user/user/getIntimacyCategoryById" pamameters:dic qySucHandler:^(id  _Nonnull responseObject) {
        
        kStrongObj(self)
        IntimacyCategoryModel *intimacyModel = [IntimacyCategoryModel yy_modelWithDictionary:responseObject[@"d"][@"intimacy_category"]];
        
        [self.iconImg qyFunc_setImageWithUrl:intimacyModel.intimacy_category_icon_1];

        
        
         NSArray * array= [NSArray yy_modelArrayWithClass:[LeveLModel class] json:responseObject[@"d"][@"intimacy_category_levels"]];
        
        [self.effectArray removeAllObjects];
        [self.iconArray removeAllObjects];
        
        for (LeveLModel * model in array) {
          
            if (model.ornaments.count >0) {
                for (OrnamentsModel *giftModel in model.ornaments) {
                    giftModel.level = model.level;
                }
                [self.effectArray addObjectsFromArray:model.ornaments];
            }
          
            if (model.icon.isNotBlank){
                [self.iconArray addObject:model];
            }
        }

        NSInteger count = 0;
        if (self.effectArray.count % 4 == 0) {
            count = self.effectArray.count / 4;
        }else{
            count = self.effectArray.count / 4 + 1;
        }
        [self.effectCollectionView mas_updateConstraints:^(MASConstraintMaker *make) {
            make.height.offset(kScaleWidth(100) * count);
        }];
        
        
        NSInteger iconCount = 0;
        if (self.iconArray.count % 4 == 0) {
            iconCount = self.iconArray.count / 4;
        }else{
            iconCount = self.iconArray.count / 4 + 1;
        }
        [self.iconCollectionView mas_updateConstraints:^(MASConstraintMaker *make) {
            make.height.offset(kScaleWidth(30) * iconCount);
        }];
        [self.effectCollectionView reloadData];
        [self.iconCollectionView reloadData];
        
        self.relationDes.text = intimacyModel.intimacy_category_caption;
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
}


-(NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section{
    if (collectionView == self.effectCollectionView) {
        return self.effectArray.count;
    }
    return self.iconArray.count;
}

//cell 的高度
- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout*)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath
{        
    
    CGFloat width = (kWidth - kScaleWidth(16))/4 - 0.0001;
    if (collectionView == self.effectCollectionView) {
        return CGSizeMake(width, kScaleWidth(100));
    }
    return CGSizeMake(width, kScaleWidth(30));
}
-(UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath
{
    if (collectionView == self.effectCollectionView) {
        TFBtwEffecCollectionViewCell * cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"TFBtwEffecCollectionViewCell" forIndexPath:indexPath];
        [cell initWithCateModel:self.cateModel model:[self.effectArray ls_objectAtIndex:indexPath.row]];
        return cell;
    }

    TFBtwIconCollectionViewCell * cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"TFBtwIconCollectionViewCell" forIndexPath:indexPath];
    cell.model = [self.iconArray ls_objectAtIndex:indexPath.row];
    return cell;
}


-(UIView *)listView{
    return self.view;
}

- (UIScrollView *)scrollView {
    if (!_scrollView) {
        _scrollView = [[UIScrollView alloc] init];
        [self.view addSubview:_scrollView];
        
        kWeakObj(self);
        self.scrollView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
            kStrongObj(self);
            [self requestData];
            [self requestCategoryById];
        }];
        
        [_scrollView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.left.right.bottom.equalTo(self.view);
        }];
    }
    return _scrollView;
}

-(TFBtwRelationView *)relationView{
    if (!_relationView) {
        _relationView = [[TFBtwRelationView alloc] initWithFrame:CGRectZero];
        _relationView.clipsToBounds = true;
    }
    return _relationView;
}

-(UICollectionView *)effectCollectionView{
    if (!_effectCollectionView) {
        HistoryCollectionViewFlowLayout * layout = [[HistoryCollectionViewFlowLayout alloc] init];
        layout.minimumInteritemSpacing = 0;
        layout.minimumLineSpacing = 0;
        layout.listItemSpace = 0;
        layout.sectionInset = UIEdgeInsetsMake(0, 0, -kSafeAreaBottomHeight, 0);

        UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
        collectionView.backgroundColor = [UIColor clearColor];
        collectionView.dataSource = self;
        collectionView.delegate = self;
        [collectionView qyFunc_contentInsetAdjustmentBehavior];
        [collectionView registerClass:[TFBtwEffecCollectionViewCell class] forCellWithReuseIdentifier:@"TFBtwEffecCollectionViewCell"];
        
        _effectCollectionView = collectionView;
    }
    return _effectCollectionView;
}
-(UICollectionView *)iconCollectionView{
    if (!_iconCollectionView) {
        HistoryCollectionViewFlowLayout * layout = [[HistoryCollectionViewFlowLayout alloc] init];
        layout.minimumInteritemSpacing = 0;
        layout.minimumLineSpacing = 0;
        layout.listItemSpace = 0;
        layout.sectionInset = UIEdgeInsetsMake(0,0, -kSafeAreaBottomHeight, 0);

        UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
        collectionView.backgroundColor = [UIColor clearColor];
        collectionView.dataSource = self;
        collectionView.delegate = self;
        [collectionView qyFunc_contentInsetAdjustmentBehavior];
        [collectionView registerClass:[TFBtwIconCollectionViewCell class] forCellWithReuseIdentifier:@"TFBtwIconCollectionViewCell"];
        
        _iconCollectionView = collectionView;
    }
    return _iconCollectionView;
}


@end
