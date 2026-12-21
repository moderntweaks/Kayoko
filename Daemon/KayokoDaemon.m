//
//  KayokoDaemon.m
//  Kayoko
//
//  Created by Alexandra Aurora Göttlicher
//  Modern Tweaks (2026): the daemon reads the pasteboard itself. Since iOS 16 the pasteboard
//  gives its contents only to processes it trusts to read it, and SpringBoard is not one of
//  them; the daemon is, by its entitlements.
//

#import "KayokoDaemon.h"
#import "../Manager/PasteboardManager.h"
#import "../Preferences/PreferenceKeys.h"
#import <notify.h>

static void loadPreferences(void) {
    NSUserDefaults* preferences = [[NSUserDefaults alloc] initWithSuiteName:kPreferencesIdentifier];
    [preferences registerDefaults:@{
        kPreferenceKeyEnabled: @(kPreferenceKeyEnabledDefaultValue),
        kPreferenceKeyMaximumHistoryAmount: @(kPreferenceKeyMaximumHistoryAmountDefaultValue),
        kPreferenceKeySaveText: @(kPreferenceKeySaveTextDefaultValue),
        kPreferenceKeySaveImages: @(kPreferenceKeySaveImagesDefaultValue),
        kPreferenceKeyAutomaticallyPaste: @(kPreferenceKeyAutomaticallyPasteDefaultValue)
    }];
    PasteboardManager* manager = [PasteboardManager sharedInstance];
    [manager setMaximumHistoryAmount:[[preferences objectForKey:kPreferenceKeyMaximumHistoryAmount] unsignedIntegerValue]];
    [manager setSaveText:[[preferences objectForKey:kPreferenceKeySaveText] boolValue]];
    [manager setSaveImages:[[preferences objectForKey:kPreferenceKeySaveImages] boolValue]];
    [manager setAutomaticallyPaste:[[preferences objectForKey:kPreferenceKeyAutomaticallyPaste] boolValue]];
}

@implementation KayokoDaemon
/**
 * Pulls each change of the pasteboard into the history.
 */
- (instancetype)init {
	self = [super init];

	if (self) {
		loadPreferences();
		notify_register_dispatch("com.apple.pasteboard.notify.changed", &(_token), dispatch_get_main_queue(), ^(int _) {
			loadPreferences();
			[[PasteboardManager sharedInstance] pullPasteboardChanges];
		});
	}

	return self;
}

/**
 * Deallocates the daemon.
 */
- (void)dealloc {
	notify_cancel(_token);
}
@end

static KayokoDaemon* theDaemon;

/**
 * Starts the daemon.
 */
int main(int argc, char** argv, char** envp) {
	@autoreleasepool {
		theDaemon = [[KayokoDaemon alloc] init];
		[[NSRunLoop currentRunLoop] run];
	}

	return 0;
}
