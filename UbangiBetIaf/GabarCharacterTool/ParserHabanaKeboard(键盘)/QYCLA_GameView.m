//
//  QYCLA_GameView.m
//  QYPUCT
//
//  Created by panda on 2/10/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import "QYCLA_GameView.h"
#import "QYCLA_YZEUIKit.h"

@implementation YZEGameCell
- (id)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if(self){
        
        [self setupViews];
        [self defaultLayout];
    }
    return self;
}

- (void)setupViews
{
    _qyParm_face = [[SDAnimatedImageView alloc] init];
    _qyParm_face.contentMode = UIViewContentModeScaleAspectFit;
    [self addSubview:_qyParm_face];
}

- (void)defaultLayout
{
    CGSize size = self.frame.size;
    _qyParm_face.frame = CGRectMake(0, 0, size.width, size.height);
}

- (void)setData:(NSString *)data
{
    if ([data hasSuffix:@".gif"]){
        SDAnimatedImage *image = [SDAnimatedImage imageWithContentsOfFile:data];
        _qyParm_face.image = image;
    }else{
        _qyParm_face.image = [[[QYCLA_YZEUIKit sharedInstance] getConfig] getFaceFromCache:data];
    }
    [self defaultLayout];
}
@end

@interface QYCLA_GameView ()<UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout>
@property (nonatomic, strong) UIView *qyParm_lineView;
@property (nonatomic, strong) UICollectionView *qyParm_faceCollectionView;
@property (nonatomic, strong) UICollectionViewFlowLayout *qyParm_faceFlowLayout;
@property (nonatomic, strong) UIPageControl *pageControl;
@property (nonatomic, strong) NSMutableArray *gameDataArray;
@end

static NSString * const qyParm_TFaceCell_ReuseId = @"YZEGameCell";


@implementation QYCLA_GameView

- (id)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if(self){
        self.backgroundColor = [UIColor whiteColor];
        self.gameDataArray = [NSMutableArray array];
    }
    return self;
}

- (void)setData:(NSMutableArray *)data{
    self.gameDataArray = [[NSMutableArray alloc] initWithArray:data];
    [self.qyParm_faceCollectionView reloadData];
}
- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section
{
    return self.gameDataArray.count;
}
- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath{
    
    int itemCountPerRow = 8;
    int rowCount = 3;
    CGFloat width = (self.frame.size.width - TFaceView_Page_Padding * 2 - TFaceView_Margin * (itemCountPerRow - 1)) / itemCountPerRow;
    CGFloat height = (collectionView.frame.size.height -  TFaceView_Margin * (rowCount - 1)) / rowCount;
    NSLog(@"width=%lf,height = %lf",width,height);
    return CGSizeMake(width, height);
}
-(__kindof UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath
{
    YZEGameCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:qyParm_TFaceCell_ReuseId forIndexPath:indexPath];
    NSString *path = [self.gameDataArray ls_objectAtIndex:indexPath.row];
    [cell setData:path];
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath
{
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyParm_gameView:didSelectItemAtIndexPath:)]){
        [self.delegate qyParm_gameView:self didSelectItemAtIndexPath:indexPath];
    }
}


-(UICollectionView *)qyParm_faceCollectionView{
    if (!_qyParm_faceCollectionView){
        _qyParm_faceFlowLayout = [[UICollectionViewFlowLayout alloc] init];
        _qyParm_faceFlowLayout.scrollDirection = UICollectionViewScrollDirectionVertical;
        _qyParm_faceFlowLayout.minimumLineSpacing = TFaceView_Margin;
        _qyParm_faceFlowLayout.minimumInteritemSpacing = TFaceView_Margin;
        _qyParm_faceFlowLayout.sectionInset = UIEdgeInsetsMake(0, TFaceView_Page_Padding, 0, TFaceView_Page_Padding);
        
        _qyParm_faceCollectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:_qyParm_faceFlowLayout];
        _qyParm_faceCollectionView.delegate = self;
        _qyParm_faceCollectionView.dataSource = self;
        _qyParm_faceCollectionView.showsHorizontalScrollIndicator = NO;
        _qyParm_faceCollectionView.showsVerticalScrollIndicator = NO;
        _qyParm_faceCollectionView.backgroundColor = self.backgroundColor;
        
        [_qyParm_faceCollectionView registerClass:[YZEGameCell class] forCellWithReuseIdentifier:qyParm_TFaceCell_ReuseId];
        [self addSubview:self.qyParm_faceCollectionView];
        [_qyParm_faceCollectionView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.equalTo(self);
            make.top.equalTo(self.qyParm_lineView.mas_bottom).offset(TFaceView_Margin);
            make.bottom.offset(-TFaceView_Margin-TFaceView_Page_Height);
        }];
    }
    return _qyParm_faceCollectionView;
}
-(UIView *)qyParm_lineView{
    if (!_qyParm_lineView){
        _qyParm_lineView = [[UIView alloc] init];
        _qyParm_lineView.backgroundColor = UIColorHex(0xf3f3f3);
        [self addSubview:_qyParm_lineView];
        
        [_qyParm_lineView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.top.equalTo(self);
            make.height.offset(TFaceView_Line_Height);
        }];
    }
    return _qyParm_lineView;
}
@end
