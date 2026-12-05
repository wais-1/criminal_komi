# -*- coding: utf-8 -*-

################################################################################
## Form generated from reading UI file 'EventLog.ui'
##
## Created by: Qt User Interface Compiler version 6.10.3
##
## WARNING! All changes made in this file will be lost when recompiling UI file!
################################################################################

from PySide6.QtCore import (QCoreApplication, QDate, QDateTime, QLocale,
    QMetaObject, QObject, QPoint, QRect,
    QSize, QTime, QUrl, Qt)
from PySide6.QtGui import (QBrush, QColor, QConicalGradient, QCursor,
    QFont, QFontDatabase, QGradient, QIcon,
    QImage, QKeySequence, QLinearGradient, QPainter,
    QPalette, QPixmap, QRadialGradient, QTransform)
from PySide6.QtWidgets import (QApplication, QComboBox, QDateEdit, QFrame,
    QHBoxLayout, QHeaderView, QLabel, QMainWindow,
    QMenuBar, QPushButton, QSizePolicy, QStatusBar,
    QTableView, QWidget)

class Ui_MainWindow(object):
    def setupUi(self, MainWindow):
        if not MainWindow.objectName():
            MainWindow.setObjectName(u"MainWindow")
        MainWindow.resize(799, 648)
        MainWindow.setStyleSheet(u"background: qlineargradient(\n"
"    x1: 0, y1: 0, x2: 0, y2: 1,\n"
"    stop: 0.09 #6E0204,\n"
"    stop: 0.87 #9B5D61\n"
");")
        self.centralwidget = QWidget(MainWindow)
        self.centralwidget.setObjectName(u"centralwidget")
        self.label_5 = QLabel(self.centralwidget)
        self.label_5.setObjectName(u"label_5")
        self.label_5.setGeometry(QRect(30, 20, 151, 31))
        self.label_5.setCursor(QCursor(Qt.CursorShape.PointingHandCursor))
        self.label_5.setStyleSheet(u"background-color: none;\n"
"font-size: 20pt;")
        self.label_6 = QLabel(self.centralwidget)
        self.label_6.setObjectName(u"label_6")
        self.label_6.setGeometry(QRect(30, 60, 151, 31))
        self.label_6.setCursor(QCursor(Qt.CursorShape.PointingHandCursor))
        self.label_6.setStyleSheet(u"background-color: none;\n"
"font-size: 16pt;")
        self.comboBox_log_type = QComboBox(self.centralwidget)
        self.comboBox_log_type.addItem("")
        self.comboBox_log_type.addItem("")
        self.comboBox_log_type.addItem("")
        self.comboBox_log_type.addItem("")
        self.comboBox_log_type.setObjectName(u"comboBox_log_type")
        self.comboBox_log_type.setGeometry(QRect(30, 100, 221, 31))
        self.comboBox_log_type.setStyleSheet(u"background-color: rgba(0, 0, 0, 0.25);\n"
"border-radius: 10px;")
        self.label_7 = QLabel(self.centralwidget)
        self.label_7.setObjectName(u"label_7")
        self.label_7.setGeometry(QRect(460, 60, 151, 31))
        self.label_7.setCursor(QCursor(Qt.CursorShape.PointingHandCursor))
        self.label_7.setStyleSheet(u"background-color: none;\n"
"font-size: 16pt;")
        self.comboBox_level = QComboBox(self.centralwidget)
        self.comboBox_level.addItem("")
        self.comboBox_level.addItem("")
        self.comboBox_level.addItem("")
        self.comboBox_level.addItem("")
        self.comboBox_level.addItem("")
        self.comboBox_level.setObjectName(u"comboBox_level")
        self.comboBox_level.setGeometry(QRect(460, 100, 231, 31))
        self.comboBox_level.setStyleSheet(u"background-color: rgba(0, 0, 0, 0.25);\n"
"border-radius: 10px;")
        self.label_8 = QLabel(self.centralwidget)
        self.label_8.setObjectName(u"label_8")
        self.label_8.setGeometry(QRect(30, 140, 151, 31))
        self.label_8.setCursor(QCursor(Qt.CursorShape.PointingHandCursor))
        self.label_8.setStyleSheet(u"background-color: none;\n"
"font-size: 16pt;")
        self.dateEdit_start = QDateEdit(self.centralwidget)
        self.dateEdit_start.setObjectName(u"dateEdit_start")
        self.dateEdit_start.setGeometry(QRect(30, 180, 110, 22))
        self.dateEdit_end = QDateEdit(self.centralwidget)
        self.dateEdit_end.setObjectName(u"dateEdit_end")
        self.dateEdit_end.setGeometry(QRect(460, 180, 110, 22))
        self.label_9 = QLabel(self.centralwidget)
        self.label_9.setObjectName(u"label_9")
        self.label_9.setGeometry(QRect(460, 140, 151, 31))
        self.label_9.setCursor(QCursor(Qt.CursorShape.PointingHandCursor))
        self.label_9.setStyleSheet(u"background-color: none;\n"
"font-size: 16pt;")
        self.tableView_logs = QTableView(self.centralwidget)
        self.tableView_logs.setObjectName(u"tableView_logs")
        self.tableView_logs.setGeometry(QRect(30, 320, 741, 192))
        self.tableView_logs.setStyleSheet(u"background-color: rgba(0, 0, 0, 0.25);\n"
"border-radius: 20px;")
        self.label_10 = QLabel(self.centralwidget)
        self.label_10.setObjectName(u"label_10")
        self.label_10.setGeometry(QRect(30, 280, 151, 31))
        self.label_10.setCursor(QCursor(Qt.CursorShape.PointingHandCursor))
        self.label_10.setStyleSheet(u"background-color: none;\n"
"font-size: 16pt;")
        self.pushButton_csv = QPushButton(self.centralwidget)
        self.pushButton_csv.setObjectName(u"pushButton_csv")
        self.pushButton_csv.setGeometry(QRect(30, 530, 172, 26))
        sizePolicy = QSizePolicy(QSizePolicy.Policy.Fixed, QSizePolicy.Policy.Fixed)
        sizePolicy.setHorizontalStretch(0)
        sizePolicy.setVerticalStretch(0)
        sizePolicy.setHeightForWidth(self.pushButton_csv.sizePolicy().hasHeightForWidth())
        self.pushButton_csv.setSizePolicy(sizePolicy)
        self.pushButton_csv.setCursor(QCursor(Qt.CursorShape.PointingHandCursor))
        self.pushButton_csv.setStyleSheet(u"border-radius: 10px;\n"
"background-color: #3D0A0A;\n"
"padding: 5px;\n"
"color: #FFE5E5;")
        self.pushButton_excel = QPushButton(self.centralwidget)
        self.pushButton_excel.setObjectName(u"pushButton_excel")
        self.pushButton_excel.setGeometry(QRect(210, 530, 172, 26))
        sizePolicy.setHeightForWidth(self.pushButton_excel.sizePolicy().hasHeightForWidth())
        self.pushButton_excel.setSizePolicy(sizePolicy)
        self.pushButton_excel.setCursor(QCursor(Qt.CursorShape.PointingHandCursor))
        self.pushButton_excel.setStyleSheet(u"border-radius: 10px;\n"
"background-color: #3D0A0A;\n"
"padding: 5px;\n"
"color: #FFE5E5;")
        self.pushButton_clear = QPushButton(self.centralwidget)
        self.pushButton_clear.setObjectName(u"pushButton_clear")
        self.pushButton_clear.setGeometry(QRect(390, 530, 172, 26))
        sizePolicy.setHeightForWidth(self.pushButton_clear.sizePolicy().hasHeightForWidth())
        self.pushButton_clear.setSizePolicy(sizePolicy)
        self.pushButton_clear.setCursor(QCursor(Qt.CursorShape.PointingHandCursor))
        self.pushButton_clear.setStyleSheet(u"border-radius: 10px;\n"
"background-color: #3D0A0A;\n"
"padding: 5px;\n"
"color: #FFE5E5;")
        self.frame = QFrame(self.centralwidget)
        self.frame.setObjectName(u"frame")
        self.frame.setGeometry(QRect(30, 210, 721, 71))
        self.frame.setStyleSheet(u"background-color: none;")
        self.horizontalLayout_3 = QHBoxLayout(self.frame)
        self.horizontalLayout_3.setObjectName(u"horizontalLayout_3")
        self.frame1 = QFrame(self.frame)
        self.frame1.setObjectName(u"frame1")
        self.frame1.setStyleSheet(u"background-color: none;")
        self.horizontalLayout = QHBoxLayout(self.frame1)
        self.horizontalLayout.setObjectName(u"horizontalLayout")
        self.label_11 = QLabel(self.frame1)
        self.label_11.setObjectName(u"label_11")
        self.label_11.setCursor(QCursor(Qt.CursorShape.PointingHandCursor))
        self.label_11.setStyleSheet(u"background-color: none;\n"
"font-size: 16pt;")

        self.horizontalLayout.addWidget(self.label_11)

        self.label_dadata_size = QLabel(self.frame1)
        self.label_dadata_size.setObjectName(u"label_dadata_size")
        sizePolicy1 = QSizePolicy(QSizePolicy.Policy.Minimum, QSizePolicy.Policy.Fixed)
        sizePolicy1.setHorizontalStretch(0)
        sizePolicy1.setVerticalStretch(0)
        sizePolicy1.setHeightForWidth(self.label_dadata_size.sizePolicy().hasHeightForWidth())
        self.label_dadata_size.setSizePolicy(sizePolicy1)
        self.label_dadata_size.setCursor(QCursor(Qt.CursorShape.PointingHandCursor))
        self.label_dadata_size.setStyleSheet(u"background-color: none;\n"
"font-size: 16pt;")

        self.horizontalLayout.addWidget(self.label_dadata_size)


        self.horizontalLayout_3.addWidget(self.frame1)

        self.frame2 = QFrame(self.frame)
        self.frame2.setObjectName(u"frame2")
        self.frame2.setStyleSheet(u"background-color: none;")
        self.horizontalLayout_2 = QHBoxLayout(self.frame2)
        self.horizontalLayout_2.setObjectName(u"horizontalLayout_2")
        self.label_13 = QLabel(self.frame2)
        self.label_13.setObjectName(u"label_13")
        self.label_13.setCursor(QCursor(Qt.CursorShape.PointingHandCursor))
        self.label_13.setStyleSheet(u"background-color: none;\n"
"font-size: 16pt;")

        self.horizontalLayout_2.addWidget(self.label_13)

        self.label_app_size = QLabel(self.frame2)
        self.label_app_size.setObjectName(u"label_app_size")
        sizePolicy1.setHeightForWidth(self.label_app_size.sizePolicy().hasHeightForWidth())
        self.label_app_size.setSizePolicy(sizePolicy1)
        self.label_app_size.setCursor(QCursor(Qt.CursorShape.PointingHandCursor))
        self.label_app_size.setStyleSheet(u"background-color: none;\n"
"font-size: 16pt;")

        self.horizontalLayout_2.addWidget(self.label_app_size)


        self.horizontalLayout_3.addWidget(self.frame2)

        self.pushButton_csv_2 = QPushButton(self.frame)
        self.pushButton_csv_2.setObjectName(u"pushButton_csv_2")
        sizePolicy.setHeightForWidth(self.pushButton_csv_2.sizePolicy().hasHeightForWidth())
        self.pushButton_csv_2.setSizePolicy(sizePolicy)
        self.pushButton_csv_2.setCursor(QCursor(Qt.CursorShape.PointingHandCursor))
        self.pushButton_csv_2.setStyleSheet(u"border-radius: 10px;\n"
"background-color: #3D0A0A;\n"
"padding: 5px;\n"
"color: #FFE5E5;")

        self.horizontalLayout_3.addWidget(self.pushButton_csv_2)

        MainWindow.setCentralWidget(self.centralwidget)
        self.menubar = QMenuBar(MainWindow)
        self.menubar.setObjectName(u"menubar")
        self.menubar.setGeometry(QRect(0, 0, 799, 33))
        MainWindow.setMenuBar(self.menubar)
        self.statusbar = QStatusBar(MainWindow)
        self.statusbar.setObjectName(u"statusbar")
        MainWindow.setStatusBar(self.statusbar)

        self.retranslateUi(MainWindow)

        QMetaObject.connectSlotsByName(MainWindow)
    # setupUi

    def retranslateUi(self, MainWindow):
        MainWindow.setWindowTitle(QCoreApplication.translate("MainWindow", u"MainWindow", None))
        self.label_5.setText(QCoreApplication.translate("MainWindow", u"\u0416\u0443\u0440\u043d\u0430\u043b \u0441\u043e\u0431\u044b\u0442\u0438\u0439", None))
        self.label_6.setText(QCoreApplication.translate("MainWindow", u"\u0422\u0438\u043f \u0436\u0443\u0440\u043d\u0430\u043b\u0430", None))
        self.comboBox_log_type.setItemText(0, QCoreApplication.translate("MainWindow", u"\u0412\u0441\u0435 \u0436\u0443\u0440\u043d\u0430\u043b\u044b", None))
        self.comboBox_log_type.setItemText(1, QCoreApplication.translate("MainWindow", u"\u0416\u0443\u0440\u043d\u0430\u043b \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f", None))
        self.comboBox_log_type.setItemText(2, QCoreApplication.translate("MainWindow", u"\u0416\u0443\u0440\u043d\u0430\u043b DaData", None))
        self.comboBox_log_type.setItemText(3, QCoreApplication.translate("MainWindow", u"\u0416\u0443\u0440\u043d\u0430\u043b \u0434\u0435\u0439\u0441\u0442\u0432\u0438\u0439 \u043f\u043e\u043b\u044c\u0437\u043e\u0432\u0430\u0442\u0435\u043b\u044f", None))

        self.label_7.setText(QCoreApplication.translate("MainWindow", u"\u0423\u0440\u043e\u0432\u0435\u043d\u044c", None))
        self.comboBox_level.setItemText(0, QCoreApplication.translate("MainWindow", u"\u0412\u0441\u0435 \u0443\u0440\u043e\u0432\u043d\u0438", None))
        self.comboBox_level.setItemText(1, QCoreApplication.translate("MainWindow", u"INFO", None))
        self.comboBox_level.setItemText(2, QCoreApplication.translate("MainWindow", u"WARNING", None))
        self.comboBox_level.setItemText(3, QCoreApplication.translate("MainWindow", u"ERROR", None))
        self.comboBox_level.setItemText(4, QCoreApplication.translate("MainWindow", u"CRITICAL", None))

        self.label_8.setText(QCoreApplication.translate("MainWindow", u"\u0414\u0430\u0442\u0430 \u043d\u0430\u0447\u0430\u043b\u0430", None))
        self.label_9.setText(QCoreApplication.translate("MainWindow", u"\u0414\u0430\u0442\u0430 \u043e\u043a\u043e\u043d\u0447\u0430\u043d\u0438\u044f", None))
        self.label_10.setText(QCoreApplication.translate("MainWindow", u"\u0422\u0430\u0431\u043b\u0438\u0446\u0430 \u0441\u043e\u0431\u044b\u0442\u0438\u0439", None))
        self.pushButton_csv.setText(QCoreApplication.translate("MainWindow", u"\u042d\u043a\u0441\u043f\u043e\u0440\u0442 CSV", None))
        self.pushButton_excel.setText(QCoreApplication.translate("MainWindow", u"\u042d\u043a\u0441\u043f\u043e\u0440\u0442 Excel", None))
        self.pushButton_clear.setText(QCoreApplication.translate("MainWindow", u"\u041e\u0447\u0438\u0441\u0442\u043a\u0430 \u043b\u043e\u0433\u043e\u0432", None))
        self.label_11.setText(QCoreApplication.translate("MainWindow", u"\u0420\u0430\u0437\u043c\u0435\u0440 dadata_api.log:", None))
        self.label_dadata_size.setText(QCoreApplication.translate("MainWindow", u"size", None))
        self.label_13.setText(QCoreApplication.translate("MainWindow", u"\u0420\u0430\u0437\u043c\u0435\u0440 app.log:", None))
        self.label_app_size.setText(QCoreApplication.translate("MainWindow", u"size", None))
        self.pushButton_csv_2.setText(QCoreApplication.translate("MainWindow", u"\u041e\u0431\u043d\u043e\u0432\u0438\u0442\u044c \u0440\u0430\u0437\u043c\u0435\u0440\u044b", None))
    # retranslateUi

