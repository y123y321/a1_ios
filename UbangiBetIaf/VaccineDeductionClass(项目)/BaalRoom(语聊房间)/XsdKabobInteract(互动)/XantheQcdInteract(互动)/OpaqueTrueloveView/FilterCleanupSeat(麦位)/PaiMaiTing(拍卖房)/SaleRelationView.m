//
//  QYCLA_PatterRelationView.m
//  QYPUCT
//
//  Created by panda on 19/8/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import "SaleRelationView.h"
#import "SaleRelationCollectionViewCell.h"
#import "SaleRelationModel.h"

@interface SaleRelationView ()<UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout,UITextFieldDelegate>

@property (nonatomic, weak) UILabel *titleLab;
@property (nonatomic, weak) UILabel *dayLab;


@property (nonatomic, strong) UICollectionView *collectionView;
@property (nonatomic, strong) NSArray *listArray;

@property (nonatomic, strong) UICollectionView *dayCollectionView;
@property (nonatomic, strong) NSArray *dayArray;

@property (nonatomic, copy) NSString *roomId;
@property (nonatomic, weak) UITextField *textField;

@property (nonatomic, strong)  UIImageView *contViewBg;

@property (nonatomic, weak) UIView * contView;




@end

@implementation SaleRelationView

-(instancetype)initWithFrame:(CGRect)frame roomId:(NSString *)roomId{
    if (self = [super initWithFrame:frame]){
        self.roomId = roomId;
        self.listArray = [NSArray array];
        self.dayArray = [NSArray array];
        
        [self registerNotification];

        [self initView];
    }
    return self;
}

-(void)alphaClick{
    [self endEditing:true];
}

-(void)initView{
    
    UIView * alphaView = [[UIView alloc] init];
    alphaView.backgroundColor = kRGBColor(0x000000, 0.3);
    [self addSubview:alphaView];
    alphaView.frame = self.bounds;
    [alphaView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(alphaClick)]];
    
    
    UIView * contView = [[UIView alloc] init];
    [self addSubview:contView];
    [contView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.mas_equalTo(kScaleWidth(255));
        make.top.offset(kScaleWidth(160));
        make.centerX.offset(0);
        make.height.offset(kScaleWidth(360));
    }];
    
    self.contView = contView;
    
    self.contViewBg = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"sale_relation_bg"]];
    self.contViewBg.contentMode = UIViewContentModeScaleToFill;
    [contView addSubview:self.contViewBg];
    [self.contViewBg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.bottom.right.equalTo(contView);
    }];
    
    UILabel *titleLab = [[UILabel alloc] init];
    titleLab.tag = 1000;
    titleLab.textColor = [UIColor whiteColor];
    titleLab.font = kGlobelMediumFont(13);
    titleLab.textAlignment = NSTextAlignmentCenter;
    titleLab.text = @"选择拍卖关系";
    [contView addSubview:titleLab];
    [titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kScaleWidth(75));
        make.centerX.equalTo(contView);
        make.height.offset(kScaleWidth(16));
    }];
    self.titleLab = titleLab;

    [contView addSubview:self.collectionView];
    [self.collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(contView);
        make.top.equalTo(titleLab.mas_bottom);
        make.height.offset(kScaleWidth(40));
    }];
    
    UILabel *dayLab = [[UILabel alloc] init];
    dayLab.tag = 2000;
    dayLab.textColor = [UIColor whiteColor];
    dayLab.font = kGlobelMediumFont(13);
    dayLab.textAlignment = NSTextAlignmentCenter;
    dayLab.text = @"选择拍卖天数";
    [contView addSubview:dayLab];
    [dayLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.collectionView.mas_bottom).offset(kScaleWidth(16));
        make.centerX.equalTo(contView);
        make.height.offset(kScaleWidth(16));
    }];
    self.dayLab = dayLab;

    [contView addSubview:self.dayCollectionView];
    [self.dayCollectionView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(contView);
        make.top.equalTo(dayLab.mas_bottom);
        make.height.offset(kScaleWidth(40));
    }];
    
    UILabel *priceLab = [[UILabel alloc] init];
    priceLab.textColor = [UIColor whiteColor];
    priceLab.font = kGlobelMediumFont(13);
    priceLab.textAlignment = NSTextAlignmentCenter;
    priceLab.text = @"设置起拍价格";
    [contView addSubview:priceLab];
    [priceLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.dayCollectionView.mas_bottom).offset(kScaleWidth(16));
        make.centerX.equalTo(contView);
        make.height.offset(kScaleWidth(16));
    }];
    
    UITextField *tex = [UITextField new];
    tex.placeholder = @"请输入起拍价格";
    tex.font = kGlobelMediumFont(13);
    tex.textColor = kWhiteColor;
    tex.backgroundColor = kColor(0x2A110E);
    tex.delegate = self;
    tex.leftViewMode = UITextFieldViewModeAlways;
    tex.leftView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, kScaleWidth(15), kScaleWidth(30))];
    tex.keyboardType = UIKeyboardTypeNumberPad;
    tex.layer.cornerRadius = 5;
    tex.layer.masksToBounds = true;
    tex.layer.borderColor = kColor(0xFFFBD5).CGColor;
    tex.layer.borderWidth = 0.5;
    tex.tintColor = kWhiteColor;
    tex.attributedPlaceholder = [[NSMutableAttributedString alloc]initWithString:@"请输入起拍价格" attributes:@{NSForegroundColorAttributeName:kColor(0x6B6B6B)}];

        
    [contView addSubview:tex];
    [tex mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(priceLab.mas_bottom).offset(kScaleWidth(10));
        make.right.equalTo(contView).offset(-kScaleWidth(13));
        make.height.offset(kScaleWidth(30));
//        make.bottom.equalTo(contViewBg.mas_bottom).offset(-kScaleWidth(28));
    }];
    self.textField = tex;
    
    UILabel *zhuanshi = [[UILabel alloc] init];
    zhuanshi.textColor = [UIColor whiteColor];
    zhuanshi.font = kGlobelMediumFont(13);
    zhuanshi.textAlignment = NSTextAlignmentCenter;
    zhuanshi.text = @"钻石";
    [contView addSubview:zhuanshi];
    [zhuanshi mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(tex);
        make.right.equalTo(tex.mas_left).offset(-kScaleWidth(7));
        make.height.offset(kScaleWidth(16));
        make.width.offset(kScaleWidth(28));
    }];
    
    UIImageView * zhuanshiImg = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"sale_zhuanshi"]];
    [contView addSubview:zhuanshiImg];
    [zhuanshiImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.offset(kScaleWidth(16));
        make.height.offset(kScaleWidth(12));
        make.centerY.equalTo(zhuanshi);
        make.left.offset(kScaleWidth(20));
        make.right.equalTo(zhuanshi.mas_left).offset(-kScaleWidth(2));
    }];
    

    
    UIButton *cancleBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    [cancleBtn addTarget:self action:@selector(cacleClick) forControlEvents:UIControlEventTouchUpInside];
    [cancleBtn setImage:[UIImage imageNamed:@"sale_cancle"] forState:UIControlStateNormal];
    [self addSubview:cancleBtn];
    [cancleBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(contView.mas_bottom).offset(kScaleWidth(5));
        make.height.offset(kScaleWidth(42));
        make.left.equalTo(contView);
    }];
    
    UIButton *sureBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    [sureBtn addTarget:self action:@selector(sureClick) forControlEvents:UIControlEventTouchUpInside];
    [sureBtn setImage:[UIImage imageNamed:@"sale_sure"] forState:UIControlStateNormal];
    [self addSubview:sureBtn];
    [sureBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(contView.mas_bottom).offset(kScaleWidth(5));
        make.height.offset(kScaleWidth(42));
        make.left.equalTo(cancleBtn.mas_right).offset(kScaleWidth(6));
        make.right.equalTo(contView);
        make.width.equalTo(cancleBtn);
    }];
  
}

-(void)setModel:(SaleRelationModel *)model{
    _model = model;
    
    AsyncRunInMain(^{
        self.listArray = [NSArray arrayWithArray:model.intimacy_categorys];
        [self.collectionView reloadData];
        CGFloat height = self.collectionView.collectionViewLayout.collectionViewContentSize.height;
        [self.collectionView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.right.offset(0);
            make.top.equalTo(self.titleLab.mas_bottom);
            make.height.offset(height);
        }];
        
        IntimacyCategorys * dayModel = model.intimacy_categorys.firstObject;
        self.dayArray = [NSArray arrayWithArray:dayModel.intimacy_days];
        [self.dayCollectionView reloadData];
        
        CGFloat dayHeight = self.dayCollectionView.collectionViewLayout.collectionViewContentSize.height;
        [self.dayCollectionView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.right.offset(0);
            make.top.equalTo(self.dayLab.mas_bottom);
            make.height.offset(dayHeight);
        }];
        
        CGFloat allHeight = kScaleWidth(210) + height + dayHeight;
        [self.contView mas_updateConstraints:^(MASConstraintMaker *make) {
              make.height.offset(allHeight);
          }];
        self.contViewBg.size = CGSizeMake(kScaleWidth(255), allHeight);
        self.contViewBg.image = [[UIImage imageNamed:@"sale_relation_bg"] qyFunc_defaultCapInsetsResizableImage];
        [self layoutIfNeeded];
        [self updateConstraintsIfNeeded];
    });
    
}

-(void)cacleClick{
    
    kWeakSelf
    NSMutableDictionary * dic = [NSMutableDictionary dictionary];
    dic[@"room_id"] = self.roomId;
    [[RequestManager shareInstance] qyFunc_requestWithPath:@"live/biding_room/cancelBidingConfig" pamameters:dic qySucHandler:^(id  _Nonnull responseObject) {
        weakSelf.hidden = true;
        [weakSelf endEditing:true];

    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
}


-(void)sureClick{
    
    NSMutableDictionary * dic = [NSMutableDictionary dictionary];
    dic[@"room_id"] = self.roomId;
    
    IntimacyCategorys * cateModel;
    IntimacyDays * dayModel;
    
    for (IntimacyCategorys *currentModel in self.listArray) {
        if (currentModel.seleted){
            cateModel = currentModel;
            break;
        }
    }
    for (IntimacyDays *currentModel in self.dayArray) {
        if (currentModel.seleted){
            dayModel = currentModel;
            break;
        }
    }
    
    if ([NSString isBlankString:cateModel.intimacy_category_name]){
        [Toast showTipsViewWithString:@"请选择一个拍卖关系"];
        return;
    }
    if ([NSString isBlankString:dayModel.days]){
        [Toast showTipsViewWithString:@"请选择拍卖天数"];
        return;
    }
    if ([NSString isBlankString:self.textField.text]){
        [Toast showTipsViewWithString:@"请输入起拍价格"];
        return;
    }
    if (self.textField.text.floatValue < dayModel.min_price.floatValue) {
        [Toast showTipsViewWithString:[NSString stringWithFormat:@"不能低于最低价格%@",dayModel.min_price]];
        return;
    }
    if (self.textField.text.floatValue > dayModel.max_price.floatValue) {
        [Toast showTipsViewWithString:[NSString stringWithFormat:@"不能高于最高价格%@",dayModel.max_price]];
        return;
    }
    
    dic[@"intimacy_category_id"] = cateModel.intimacy_category_id;
    dic[@"intimacy_days"] = dayModel.days;
    dic[@"biding_price"] = self.textField.text;
    
    kWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:@"live/biding_room/setBidingConfig" pamameters:dic qySucHandler:^(id  _Nonnull responseObject) {
        weakSelf.hidden = true;
        [weakSelf endEditing:true];
        weakSelf.textField.text = @"";
    } qyFiaHandler:^(NSError * _Nonnull error) {
        [weakSelf endEditing:true];

    }];
}

#pragma mark UICollectionView
- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView{
    return 1;
}
- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section{
    if (collectionView == self.collectionView){
        return self.listArray.count;
    }
    return self.dayArray.count;
}
- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath{
    
    SaleRelationCollectionViewCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"SaleRelationCollectionViewCell" forIndexPath:indexPath];
    if (collectionView == self.collectionView){
        cell.categoryModel = [self.listArray ls_objectAtIndex:indexPath.row];
    }else{
        cell.dayModel = [self.dayArray ls_objectAtIndex:indexPath.row];
    }
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    
    if (collectionView == self.collectionView){
        IntimacyCategorys * model = [self.listArray ls_objectAtIndex:indexPath.row];
        
        if (model.disable) return;
        
        for (IntimacyCategorys *currentModel in self.listArray) {
            if ([currentModel.intimacy_category_id isEqualToString:model.intimacy_category_id]){
                currentModel.seleted = true;
            }else{
                currentModel.seleted = false;
            }
            for (IntimacyDays *currentModel in model.intimacy_days) {
                currentModel.seleted = false;
            }
        }
        [self.collectionView reloadData];
        
        self.dayArray = [NSArray arrayWithArray:model.intimacy_days];
        [self.dayCollectionView reloadData];
        self.textField.placeholder = [NSString stringWithFormat:@"请输入起拍价格"];

        CGFloat dayHeight = self.dayCollectionView.collectionViewLayout.collectionViewContentSize.height;
        [self.dayCollectionView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.right.offset(0);
            make.top.equalTo(self.dayLab.mas_bottom);
            make.height.offset(dayHeight);
        }];
        
        
        CGFloat height = self.collectionView.collectionViewLayout.collectionViewContentSize.height;
        
        CGFloat allHeight = kScaleWidth(210) + height + dayHeight;
        [self.contView mas_updateConstraints:^(MASConstraintMaker *make) {
              make.height.offset(allHeight);
          }];
        self.contViewBg.size = CGSizeMake(kScaleWidth(255), allHeight);
        self.contViewBg.image = [[UIImage imageNamed:@"sale_relation_bg"] qyFunc_defaultCapInsetsResizableImage];
        [self layoutIfNeeded];
        [self updateConstraintsIfNeeded];

    }else{
        IntimacyDays * model = [self.dayArray ls_objectAtIndex:indexPath.row];
        for (IntimacyDays *currentModel in self.dayArray) {
            if ([currentModel.days isEqualToString:model.days]){
                currentModel.seleted = true;
            }else{
                currentModel.seleted = false;
            }
        }
        [self.dayCollectionView reloadData];
        self.textField.placeholder = [NSString stringWithFormat:@"最低起拍价%@钻石",model.min_price];
        
  
        
    }
}

#pragma mark 懒加载
- (UICollectionView *)collectionView{
    if (!_collectionView) {
        
        CGFloat cellWidth = (kScaleWidth(255) - kScaleWidth(4) *3 - kScaleWidth(12) *2)/4;
        
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc]init];
        layout.minimumLineSpacing = kScaleWidth(4);
        layout.minimumInteritemSpacing = kScaleWidth(4);
        layout.sectionInset = UIEdgeInsetsMake(kScaleWidth(6), kScaleWidth(12), 0, kScaleWidth(12));
        
        layout.itemSize = CGSizeMake(cellWidth, kScaleWidth(32));
        UICollectionView *collection = [[UICollectionView alloc]initWithFrame:CGRectZero collectionViewLayout:layout];
        collection.showsHorizontalScrollIndicator = NO;
        collection.backgroundColor = [UIColor clearColor];
        collection.bounces = false;
        [collection registerClass:[SaleRelationCollectionViewCell class] forCellWithReuseIdentifier:@"SaleRelationCollectionViewCell"];
        
        collection.delegate = self;
        collection.dataSource = self;
        _collectionView = collection;
    }
    return _collectionView;
}

- (UICollectionView *)dayCollectionView{
    if (!_dayCollectionView) {
        
        CGFloat cellWidth = (kScaleWidth(255) - kScaleWidth(4) *3 - kScaleWidth(12) *2)/4;

        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc]init];
        layout.minimumLineSpacing = kScaleWidth(4);
        layout.minimumInteritemSpacing = kScaleWidth(4);
        layout.sectionInset = UIEdgeInsetsMake(kScaleWidth(6), kScaleWidth(12), 0, kScaleWidth(12));
        
        layout.itemSize = CGSizeMake(cellWidth, kScaleWidth(32));
        UICollectionView *collection = [[UICollectionView alloc]initWithFrame:CGRectZero collectionViewLayout:layout];
        collection.showsHorizontalScrollIndicator = NO;
        collection.backgroundColor = [UIColor clearColor];
        collection.bounces = false;
        [collection registerClass:[SaleRelationCollectionViewCell class] forCellWithReuseIdentifier:@"SaleRelationCollectionViewCell"];
        collection.delegate = self;
        collection.dataSource = self;
        _dayCollectionView = collection;
    }
    return _dayCollectionView;
}


- (BOOL)textField:(UITextField *)textField shouldChangeCharactersInRange:(NSRange)range replacementString:(NSString *)string
{
    NSString *tem = [[string componentsSeparatedByCharactersInSet:[NSCharacterSet whitespaceCharacterSet]]componentsJoinedByString:@""];

    if (![string isEqualToString:tem]) {
        return NO;
    }
    return YES;
}

#pragma mark -notify
-(void)registerNotification{
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(keyboardWillShow:) name:UIKeyboardWillShowNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(keyboardWillHide:) name:UIKeyboardWillHideNotification object:nil];
}

- (void)keyboardWillShow:(NSNotification *)notification
{
  
    //获取键盘弹出的时间
    double duration = [notification.userInfo[UIKeyboardAnimationDurationUserInfoKey] doubleValue];

    //差值小于0，做平移变换
    [UIView animateWithDuration:duration animations:^{
         self.transform = CGAffineTransformMakeTranslation(0, -100);
    }];
}

- (void)keyboardWillHide:(NSNotification *)notification
{
  //获取键盘弹出的时间
  double duration = [notification.userInfo[UIKeyboardAnimationDurationUserInfoKey] doubleValue];
  //还原
  [UIView animateWithDuration:duration animations:^{
     self.transform = CGAffineTransformMakeTranslation(0, 0);
  }];
}
-(void)dealloc{
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}
@end
