package com.atech.gym_app

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.net.Uri
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetBackgroundIntent
import es.antonborri.home_widget.HomeWidgetProvider

/**
 * Home-screen widget (decision #31): three square buttons, Coffee · Meal ·
 * Snack. Each tap is logged in the background by Dart (onWidgetAction in
 * lib/widget/home_widget.dart) without opening the app; the tapped button
 * shows "✓" for a moment ("done" key).
 */
class GymWidgetProvider : HomeWidgetProvider() {
    private val buttons = listOf(
        Triple(R.id.widget_coffee, "coffee", "Coffee"),
        Triple(R.id.widget_meal, "meal", "Meal"),
        Triple(R.id.widget_snack, "snack", "Snack"),
    )

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences,
    ) {
        val done = widgetData.getString("done", null)
        for (id in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.gym_widget)
            for ((view, action, label) in buttons) {
                views.setTextViewText(view, if (action == done) "✓" else label)
                views.setOnClickPendingIntent(
                    view,
                    HomeWidgetBackgroundIntent.getBroadcast(context, Uri.parse("gym://$action")),
                )
            }
            appWidgetManager.updateAppWidget(id, views)
        }
    }
}
