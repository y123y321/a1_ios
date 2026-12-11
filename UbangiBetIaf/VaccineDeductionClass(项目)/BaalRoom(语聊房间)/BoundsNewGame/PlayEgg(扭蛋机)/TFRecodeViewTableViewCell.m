//
//  TFRecodeViewTableViewCell.m
//  QYPUCT
//
//  Created by panda on 20/11/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import "TFRecodeViewTableViewCell.h"
#import "HistoryCollectionViewFlowLayout.h"
#import "TFRecodeViewCell.h"

@interface TFRecodeViewTableViewCell ()<UICollectionViewDataSource,UICollectionViewDelegate>
@property (nonatomic,strong) UICollectionView *collectionView;

@property (nonatomic,strong) NSArray *listArray;
@property (nonatomic,strong) UILabel *timeLab;

@end

@implementation TFRecodeViewTableViewCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier{
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.contentView.backgroundColor = [UIColor clearColor];
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        self.backgroundColor = [UIColor clearColor];
        [self initView];
    }
    return self;
}

-(void)initView{
    
    UIView *viewBg = [[UIView alloc] init];
    viewBg.backgroundColor = kColor(0xF6A9BE);
    viewBg.layer.cornerRadius = kScaleWidth(5);
    viewBg.layer.masksToBounds = true;
    [self.contentView addSubview:viewBg];
    [viewBg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(0));
        make.right.offset(-kScaleWidth(0));
        make.top.offset(kScaleWidth(5));
        make.bottom.offset(-kScaleWidth(5));
    }];
    
    UILabel *text = [[UILabel alloc] init];
    text.text = @"获得";
    text.textColor = kColor(0xC15D6A);
    text.font = kGlobelMediumFont(12);
    [viewBg addSubview:text];
    [text mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(7));
        make.top.offset(kScaleWidth(7));
        make.height.offset(kScaleWidth(16));
    }];
    
    self.timeLab = [[UILabel alloc] init];
    self.timeLab.text = @"";
    self.timeLab.textColor = kColor(0x141414);
    self.timeLab.font = kGlobelMediumFont(10);
    [viewBg addSubview:self.timeLab];
    [self.timeLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.offset(-kScaleWidth(7));
        make.centerY.equalTo(text);
    }];
    
    [viewBg addSubview:self.collectionView];
    [self.collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.bottom.equalTo(viewBg);
        make.top.equalTo(text.mas_bottom).offset(kScaleWidth(6));
    }];
}

-(void)setModel:(PlayEggRecode *)model{
    _model = model;

    self.listArray = [NSArray arrayWithArray:model.capsule_toys_start_result];
    [self.collectionView reloadData];
    
    self.timeLab.text = [NSString stringWithFormat:@"%@ %@",model.show_time,model.category];
}
- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout*)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath{
    
    CGFloat width = (kWidth - kScaleWidth(42) - kScaleWidth(12) *3) /4 - 0.001;
    return CGSizeMake(width, kScaleWidth(70));
}

-(NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section{
    return self.listArray.count;
}
-(__kindof UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath{
    TFRecodeViewCell * cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"TFRecodeViewCell" forIndexPath:indexPath];
    cell.model = [self.listArray ls_objectAtIndex:indexPath.row];
    return cell;
}

-(UICollectionView *)collectionView{
    if (!_collectionView) {
        
        HistoryCollectionViewFlowLayout * layout = [[HistoryCollectionViewFlowLayout alloc] init];
        layout.minimumInteritemSpacing = 0;
        layout.minimumLineSpacing = kScaleWidth(12);
        layout.listItemSpace = kScaleWidth(12);
        layout.sectionInset = UIEdgeInsetsMake(kScaleWidth(0), kScaleWidth(0), kScaleWidth(0), kScaleWidth(0));
    
        _collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
        _collectionView.scrollEnabled = false;
        _collectionView.dataSource = self;
        _collectionView.backgroundColor = [UIColor clearColor];
        _collectionView.delegate = self;
        [_collectionView registerClass:[TFRecodeViewCell class] forCellWithReuseIdentifier:@"TFRecodeViewCell"];
    }
    return _collectionView;
}

@end
