#import <UIKit/UIKit.h>

@interface ViewController : UIViewController { BOOL shown; }
@end

@implementation ViewController
- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor blackColor];
    UIImageView *picture = [[UIImageView alloc] initWithFrame:self.view.bounds];
    picture.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    picture.contentMode = UIViewContentModeScaleAspectFit;
    picture.image = [UIImage imageNamed:@"image.png"];
    [self.view addSubview:picture];
    [picture release];
}
- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    if (shown) return;
    shown = YES;
    [self performSelector:@selector(warn) withObject:nil afterDelay:5.0];
}
- (void)warn {
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"Connection lost"
        message:nil preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:@"okay!" style:UIAlertActionStyleDefault handler:nil]];
    [self presentViewController:alert animated:YES completion:nil];
}
@end

@interface AppDelegate : UIResponder <UIApplicationDelegate>
@property (retain, nonatomic) UIWindow *window;
@end

@implementation AppDelegate
@synthesize window;
- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)options {
    self.window = [[[UIWindow alloc] initWithFrame:[[UIScreen mainScreen] bounds]] autorelease];
    self.window.rootViewController = [[[ViewController alloc] init] autorelease];
    [self.window makeKeyAndVisible];
    return YES;
}
@end

int main(int argc, char *argv[]) {
    @autoreleasepool {
        return UIApplicationMain(argc, argv, nil, NSStringFromClass([AppDelegate class]));
    }
}
