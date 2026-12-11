
#import "QYCLA_NBLFileListShowViewController.h"
#import "QYCLA_NBLFileInfo.h"
#import "QYCLA_NBLFileItemCell.h"

static NSString *fileItemCellIdentifier = @"fileItemCellIdentifier";

@interface QYCLA_NBLFileListShowViewController ()<UITableViewDataSource, UITableViewDelegate>

@property (nonatomic, strong) UIBarButtonItem *qyParm_backButtonItem;
@property (nonatomic, strong) UIBarButtonItem *qyParm_cancelButtonItem;
@property (nonatomic, strong) UIButton        *qyParm_pasteButton;
@property (nonatomic, strong) UILabel *qyParm_currentLocationLabel;
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) NSArray *filesArr;

@property (nonatomic, assign) BOOL qyParm_previousNavBarHidden;
@property (nonatomic, assign) BOOL qyParm_previousNavBarTranslucent;
@property (nonatomic, assign) BOOL qyParm_didSavePreviousStateOfNavBar;
@property (nonatomic, assign) UIBarStyle qyParm_previousNavBarStyle;
@property (nonatomic, assign) UIStatusBarStyle qyParm_previousStatusBarStyle;
@property (nonatomic, strong) UIColor *previousNavBarTintColor;
@property (nonatomic, strong) UIColor *previousNavBarBarTintColor;
@property (nonatomic, strong) UIBarButtonItem *qyParm_previousViewControllerBackButton;
@property (nonatomic, strong) UIImage *qyParm_previousNavigationBarBackgroundImageDefault;

@end

@implementation QYCLA_NBLFileListShowViewController


- (void)dealloc
{
    _tableView.delegate = nil;
    _tableView.dataSource = nil;
}


- (void)viewDidLoad
{
    [super viewDidLoad];
    [self initUI];
    [self refreshCurrentLocation];
}


- (void)viewWillAppear:(BOOL)animated
{
    [super viewWillAppear:animated];
    [self storePreviousNavBarAppearance];
    [self setNavBarAppearance:animated];
}


- (void)viewWillDisappear:(BOOL)animated
{
    [super viewWillDisappear:animated];
    [self restorePreviousNavBarAppearance:animated];
}


- (UIBarButtonItem *)qyParm_cancelButtonItem
{
    if (!_qyParm_cancelButtonItem) {
        UIBarButtonItem *qyParm_cancelButtonItem = [[UIBarButtonItem alloc] initWithTitle:kHMD("Cancel") style:UIBarButtonItemStyleDone target:self action:@selector(cancelAction)];

        _qyParm_cancelButtonItem = qyParm_cancelButtonItem;
    }
    
    return _qyParm_cancelButtonItem;
}


- (UIBarButtonItem *)qyParm_backButtonItem
{
    if (!_qyParm_backButtonItem) {
        UIBarButtonItem *qyParm_backButtonItem = [[UIBarButtonItem alloc] initWithImage:[UIImage imageNamed:kHMD("icon.bundle/close")] style:UIBarButtonItemStylePlain target:self action:@selector(backAction)];

        _qyParm_backButtonItem = qyParm_backButtonItem;
    }
    
    return _qyParm_backButtonItem;
}


- (UILabel *)qyParm_currentLocationLabel
{
    if (!_qyParm_currentLocationLabel) {
        UILabel *qyParm_currentLocationLabel = [[UILabel alloc] initWithFrame:CGRectMake(0, 0, 200, 40)];
        qyParm_currentLocationLabel.textColor = [UIColor whiteColor];
        qyParm_currentLocationLabel.font = [UIFont systemFontOfSize:12.0f];
        qyParm_currentLocationLabel.lineBreakMode = NSLineBreakByTruncatingHead;
        _qyParm_currentLocationLabel = qyParm_currentLocationLabel;
    }
    
    return _qyParm_currentLocationLabel;
}


- (UITableView *)tableView
{
    if (!_tableView) {
        UITableView *tableView = [[UITableView alloc] initWithFrame:CGRectMake(0, 30, self.view.frame.size.width, self.view.frame.size.height - 60) style:UITableViewStylePlain];
        tableView.backgroundColor = [UIColor whiteColor];
        tableView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
        tableView.dataSource = self;
        tableView.delegate = self;
        UIView *view = [[UIView alloc] init];
        view.backgroundColor = [UIColor clearColor];
        tableView.tableFooterView = view;
        tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        [tableView registerClass:[QYCLA_NBLFileItemCell class]
          forCellReuseIdentifier:fileItemCellIdentifier];
        _tableView = tableView;
    }
    
    return _tableView;
}


- (NSArray *)filesArr
{
    if (!_filesArr) {
        NSArray *filesArr = [NSArray array];
        _filesArr = filesArr;
    }
    
    return _filesArr;
}


- (UIButton *)qyParm_pasteButton
{
    if (!_qyParm_pasteButton) {
        UIButton *qyParm_pasteButton = [[UIButton alloc] initWithFrame:CGRectMake(12, self.view.frame.size.height - 30, 60, 30)];
        [qyParm_pasteButton setTitle:kHMD("Paste") forState:UIControlStateNormal];

        [qyParm_pasteButton setTitleColor:[UIColor blueColor] forState:UIControlStateNormal];
        [qyParm_pasteButton addTarget:self action:@selector(pasteAction) forControlEvents:UIControlEventTouchUpInside];
        _qyParm_pasteButton = qyParm_pasteButton;
    }
    
    return _qyParm_pasteButton;
}


- (void)initUI
{
    self.view.backgroundColor = [UIColor whiteColor];
    self.gk_navTitleView = self.qyParm_currentLocationLabel;
    self.gk_navLeftBarButtonItem = self.qyParm_backButtonItem;
    self.gk_navRightBarButtonItem = self.qyParm_cancelButtonItem;
    [self.view addSubview:self.tableView];
    [self.view addSubview:self.qyParm_pasteButton];
}


- (void)refreshCurrentLocation
{
    [self updateCurrentLocation];
    [self listAllFiles];
}


- (void)reloadData
{
    [self.tableView reloadData];
}


- (void)updateCurrentLocation
{
    self.qyParm_currentLocationLabel.text = self.qyParm_currentLocation;
}


- (void)updateBackButton:(UIImage *)qyParm_img
{
    if ([[self.qyParm_currentLocation stringByDeletingLastPathComponent] isEqualToString:NSHomeDirectory()]) {
        self.qyParm_backButtonItem.image = qyParm_img;
    }
}


- (void)listAllFiles
{
    self.filesArr = nil;
    NSFileManager *fileManager = [NSFileManager defaultManager];
    NSError *error = nil;
    NSArray *files = [fileManager contentsOfDirectoryAtPath:self.qyParm_currentLocation error:&error];
    if (error) {
        kLog(@"an error occured : %@",error);
    } else {
        NSMutableArray *filesMutArr = [NSMutableArray arrayWithArray:self.filesArr];
        for (NSString *fileName in files) {
            NSString *filePath = [self.qyParm_currentLocation stringByAppendingPathComponent:fileName];
            BOOL qyParm_isFolder = NO;
            BOOL isFileExist = [fileManager fileExistsAtPath:filePath isDirectory:&qyParm_isFolder];
            if (isFileExist) {
                QYCLA_NBLFileInfo *fileInfo = [[QYCLA_NBLFileInfo alloc] init];
                fileInfo.fileName = fileName;
                fileInfo.filePath = filePath;
                fileInfo.qyParm_isFolder = qyParm_isFolder;
                [filesMutArr addObject:fileInfo];
            } else {
                kLog(@"file doesn't exist");
            }
        }
        
        self.filesArr = filesMutArr;
    }
    
    [self reloadData];
}


- (void)backAction
{
    if (![self.qyParm_currentLocation isEqualToString:NSHomeDirectory()]) {
        [self updateBackButton:[UIImage imageNamed:kHMD("icon.bundle/close")]];

        self.qyParm_currentLocation = [self.qyParm_currentLocation stringByDeletingLastPathComponent];
        [self refreshCurrentLocation];
    } else {
        [self dismissViewControllerAnimated:YES completion:nil];
    }
}


- (void)cancelAction
{
    [self dismissViewControllerAnimated:YES completion:nil];
}


- (void)pasteAction
{
    if (self.delegate && [self.delegate respondsToSelector:@selector(pasteWithEditType:destPath:)]) {
        [self.delegate pasteWithEditType:self.qyParm_editType destPath:self.qyParm_currentLocation];
    }
    
    [self cancelAction];
}


- (void)jumpToNextFolderWithIndexPath:(NSIndexPath *)indexPath
{
    QYCLA_NBLFileInfo *fileInfo = self.filesArr[indexPath.row];
    if (fileInfo.qyParm_isFolder) {
        self.qyParm_currentLocation = fileInfo.filePath;
        [self updateBackButton:[UIImage imageNamed:kHMD("icon.bundle/back")]];

        [self refreshCurrentLocation];
    }
}


- (void)setNavBarAppearance:(BOOL)animated
{
    [self.navigationController setNavigationBarHidden:NO animated:animated];
    UINavigationBar *qyParm_navBar = self.navigationController.navigationBar;
    qyParm_navBar.tintColor = [UIColor whiteColor];
    qyParm_navBar.barTintColor = nil;
    qyParm_navBar.shadowImage = nil;
    qyParm_navBar.translucent = YES;
    qyParm_navBar.barStyle = UIBarStyleBlackTranslucent;
    [qyParm_navBar setBackgroundImage:nil forBarMetrics:UIBarMetricsDefault];
}


- (void)storePreviousNavBarAppearance
{
    self.qyParm_didSavePreviousStateOfNavBar = YES;
    self.previousNavBarBarTintColor = self.navigationController.navigationBar.barTintColor;
    self.qyParm_previousNavBarTranslucent = self.navigationController.navigationBar.translucent;
    self.previousNavBarTintColor = self.navigationController.navigationBar.tintColor;
    self.qyParm_previousNavBarHidden = self.navigationController.navigationBarHidden;
    self.qyParm_previousNavBarStyle = self.navigationController.navigationBar.barStyle;
    self.qyParm_previousNavigationBarBackgroundImageDefault = [self.navigationController.navigationBar backgroundImageForBarMetrics:UIBarMetricsDefault];
}


- (void)restorePreviousNavBarAppearance:(BOOL)animated
{
    if (self.qyParm_didSavePreviousStateOfNavBar) {
        [self.navigationController setNavigationBarHidden:self.qyParm_previousNavBarHidden animated:animated];
        UINavigationBar *qyParm_navBar = self.navigationController.navigationBar;
        qyParm_navBar.tintColor = self.previousNavBarTintColor;
        qyParm_navBar.translucent = self.qyParm_previousNavBarTranslucent;
        qyParm_navBar.barTintColor = self.previousNavBarBarTintColor;
        qyParm_navBar.barStyle = self.qyParm_previousNavBarStyle;
        [qyParm_navBar setBackgroundImage:self.qyParm_previousNavigationBarBackgroundImageDefault forBarMetrics:UIBarMetricsDefault];
        if (self.qyParm_previousViewControllerBackButton) {
            UIViewController *previousViewController = [self.navigationController topViewController];            previousViewController.navigationItem.backBarButtonItem = self.qyParm_previousViewControllerBackButton;
            self.qyParm_previousViewControllerBackButton = nil;
        }
    }
}


- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView
{
    return 1;
}


- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    return self.filesArr.count;
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    QYCLA_NBLFileItemCell *itemCell = [tableView dequeueReusableCellWithIdentifier:fileItemCellIdentifier];
    [itemCell updateCellWithFileInfo:self.filesArr[indexPath.row]];
    return itemCell;
}


- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    [self jumpToNextFolderWithIndexPath:indexPath];
}

@end
