<?xml version='1.0' encoding='UTF-8'?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" version="1.0" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/>
 <xsl:template name="tkhaiFooter_03DKT">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<br/><span>Tôi cam kết những nội dung kê khai là đúng và chịu trách nhiệm trước pháp luật về những nội dung đã khai./.</span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b>NGƯỜI TRỰC TIẾP THỰC HIỆN DỊCH VỤ LÀM THỦ TỤC VỀ THUẾ</b>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
			<tr>
				
				<td width="25%">
					Họ và tên: <br/> <br/>
					Chứng chỉ nghiệp vụ chuyên môn 
về thuế số:
				</td>
				<td colspan="1" width="30%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/ngayKy ">
					<td width="35%" class="align-c">
					<b>ĐẠI DIỆN HỘ GIA ĐÌNH/CÁ NHÂN KINH DOANH</b>
					<br/>
					<i>(Ký, ghi rõ họ tên, xác nhận điện tử)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/ngayKy)">
					<td width="35%" style="text-align:center"/>
				</xsl:if>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c"/>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td width="35%"/>
				<td colspan="1" width="30%" class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$kskthue/nguoiKy"/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
	</xsl:template> 
  
<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>

<style type="text/css">
.box_common_content1 {
	border-left: 1px solid #D8ECFF;
	border-right: 1px solid #D8ECFF;
	padding: 10px 10px 10px 10px;
	background-color: white;
	width: 100%;
}

.div-cbt {
	border: solid 1px #ccc;
}

.parent-div div {
	/* border: solid 1px #ccc; */
	/* min-height: 100px; */
	padding: 5px;
}

.dv-ngay-nhan span {
	width: 25px !important;
	height: 25px !important;
	display: inline-block;
	border: solid 1px #555;
}

.div-ngay-nhan {
	border: solid 1px #444 !important;
	height: auto;
}

.form-ctl-2.dv-lvl2.has-cbt&gt;div {
	padding: 0px 10px !important;
}

label.lbl-noi-nhan {
	text-align: left !important;
	width: 100%;
	padding-left: 12px;
}

label {
	font-weight: normal !important;
}

label.lbl-cbt {
	font-weight: bold !important;
}

label.lbl-ngay-nhan {
	display: block;
}

.dv-ngay-nhan {
	margin: 25px 0px 5px 0px;
	border: unset !important;
}

.dv-chxh.tal-c label {
	display: block;
	margin-bottom: unset;
}

.f-bold {
	font-weight: bold !important;
}

.dv-mau-so {
	border: solid 1px #444 !important;
}

.dv-chxh .h4-ten-tkhai {
	text-transform: uppercase;
	margin-top: 15px !important;
}

.cb-to-chuc span.check-box {
	display: inline-block;
	margin: 0px 10px;
}

.dv-mst-cqt-ghi .lbl-mst-cqt-ghi {
	padding-right: 22px;
}

.dv-mst-cqt-ghi .lbl-cqt-ghi {
	padding-left: 20px;
}

.dv-mst-cqt-ghi label {
	margin-bottom: 0px !important;
}

.dv-mst-cqt-ghi {
	padding: 10px 0px;
/* 	border: solid 1px #444 !important; */
}

.cb-to-chuc {
	padding: 10px 0px;
}

.dv-title div {
	text-align: center;
}

.tc.f-bold {
	border: solid 1px #444 !important;
	width: 24%;
	margin-left: 5px;
	height: 82px;
}

.tc.f-bold div {
	border: solid 1px #444 !important;
}

.tc.f-bold div label {
	font-weight: bold !important;
}

.w-100 {
	width: 100%;
}

.w-50 {
	width: 50%;
}

.dv-lvl12 .col-md-12 input {
	width: 28%;
}

.dv-lvl2.dv-ct-13 .form-ctl-2.dv-lvl2 .col-md-12 {
	padding: 0px 10px 0px 0px !important;
}

.dv-ct-14e .col-md-6.no-p,.dv-ct-14 .col-md-6.no-p {
	padding: 0px !important;
}

.div-view {
	display: inline-block;
}

.div-hidden {
	display: none;
}

.dkt-phu-luc {
	width: 100%;
	float: left;
	margin: 15px 0px;
}

.dkt-phu-luc span {
	margin: 0px 5px;
	text-decoration: underline;
	font-size: 13px;
	font-weight: bold;
	color: #0e60c5;
}

.dkt-phu-luc span.active {
	color: #333;
	text-decoration: none;
}
body, div, td, span, input, select, p {

    font-family: Times New Roman, Helvetica, sans-serif;
    font-size: 14px !important;

}
span.font-size {
 	font-size: 13px !important;
 	font-weight: bold !important;
}
span.font-size-14 {
 	font-size: 14px !important;
 	font-weight: bold !important;
}
.box_common_content.dky-thue {

    display: table;
    box-shadow: 0px 0px 15px #ccc;
    width: 936px;
    padding: 15px 20px;
    margin: 0 auto;
    float: none;

}
.dv-mst-cqt-ghi .lbl-cqt-ghi {
	padding-left: 20px;
	font-size: 10px;
}
.dv-mau-so-05dk {
	border: solid 1px #444 !important;
	text-align: center;	
}
.dv-mau-so-03dk {
   border: solid 1px #444 !important;
	text-align: center;	
}
.tc.f-bold-05dk {
	border: solid 1px #444 !important;
	width: 23.5%;
	margin-left: 5px;
 	margin-top: 45px;
	height: auto;
}
.dv-ngay-nhan-05dk {
/* 	margin: 25px 0px 5px 0px; */
	border: unset !important;
}

body,.box_common_content.dky-thue,.box_common_content.dky-thue .frm_inputCtl,.box_common_content.dky-thue .frm_inputCtl form
	{
	width: 100%;
	float: left;
}

.tieudelon.v2 img {
	width: 20px;
	height: 20px;
	padding: 0px;
	margin-left: 15px;
}

.tieudelon.v2 span.text_tt label.tree-tieude {
	color: #777;
	font-weight: normal;
}

.tieudelon.v2 {
	height: 27px;
}

.box_common_content.dky-thue {
	width: 100%;
	float: left;
}

.dky-thue {
	margin-top: 10px;
	color: #333 !important;
	font-size: 13px;
}

.tieudelon.v2 span.text_tt label {
	font-style: italic;
}

.parent-div input[type="text"],.parent-div select {
	height: 27px;
	border-radius: 2px;
	font-size: 13px;
	height: 27px;
	border-radius: 2px;
	font-size: 13px;
	border-color: #bbb;
	background: none;
}

.form-group {
	width: 100%;
	float: left;
}

label.col-md-3.control-label {
	height: 27px !important;
	line-height: 27px;
	margin: 0px;
}

.tal-r {
	text-align: right;
}

.tal-l {
	text-align: left;
}

.tal-c {
	text-align: center;
}

.btn-dky-thue {
	height: 27px;
	border-radius: 2px !important;
	line-height: 1px !important;
	font-size: 13px !important;
	font-weight: bold !important;
	border: solid 1px #77aff5 !important;
	color: #01405d !important;
}

.btn-gr {
	width: 100%;
	float: left;
	text-align: center;
}

.div-chon-dt {
	margin-top: 15px;
}

.dky-thue input.empty-error {
	border: solid 1px red;
}

.lbl-error {
	color: red;
}

.box_common_content.dky-thue .frm_inputCtl form .parent-div {
	padding: 0px;
}

.no-p {
	padding: 0px !important;
}

.form-ctl-2 {
	width: 100%;
	float: left;
	padding: 0px !important;
}

.form-ctl-2 label {
	margin-bottom: 0px;
	padding-left: 0px !important;
}

.form-ctl-2.dv-lvl1 div {
	padding: 0px 30px 0px 0px !important;
}

.form-ctl-2.dv-lvl2 div,.form-ctl-2 div.not-child {
	padding: 0px 35px 0px 0px !important;
}

.form-ctl-2 div.not-child {
	padding: 0px 20px 0px 0px !important;
}

.parent-ctrl-2 label.lbl-title-ctrl-2 {
	font-weight: bold !important;
	color: #0d50a1;
}

.parent-ctrl-2 label.lbl-title-ctrl-2aa {
	font-weight: bold !important;
	color: #0d50a1;
	width: 20%
}

.form-ctl-2.dv-lvl1 label {
	font-weight: bold !important;
}

.form-ctl-2.dv-lvl2 {
	margin: 2px 0px 2px 10px;
}

label.lbl-title-ctrl-3 {
	display: block;
	padding-left: 10px;
	font-weight: bold !important;
	margin-bottom: 0px;
}

.parent-ctrl-2 .lbl-title-ctrl-4 {
	padding-left: 20px !important;
}

.lbl-title-ctrl-4 {
	height: 27px;
	line-height: 27px;
}

.ctrl-3-db {
	width: 46%;
}

.form-ctrl-lvl3 {
	margin-bottom: 3px;
}

.dv-ct-10 .col-md-3 label {
	/* Chrome */
	display: contents;
	/* IE */
	/* display: ruby-base-container; */
}

label.active-tieude {
	font-weight: bold !important;
}

.list-cbx label {
	/* Chrome */
	display: contents;
	/* IE */
	/* display:  ruby-base-container; */
}

.list-cbx {
	margin: 3px 0px;
}

.div-cbt {
	border: solid 1px #ccc;
}

.form-control[disabled],.form-control[readonly],fieldset[disabled] .form-control
	{
	background-color: #eee !important;
	opacity: 1;
}

.col-md-1,.col-md-2,.col-md-3,.col-md-4,.col-md-5,.col-md-6,.col-md-7,.col-md-8,.col-md-9,.col-md-10,.col-md-11,.col-md-12
	{
	float: left;
}

.col-md-12 {
	width: 100%;
}

.col-md-11 {
	width: 91.66666667%;
}

.col-md-10 {
	width: 83.33333333%;
}

.col-md-9 {
	width: 70%;
}

.col-md-8 {
	width: 66.66666667%;
}

.col-md-7 {
	width: 58.33333333%;
}

.col-md-6 {
	width: 100%;
}

.col-md-5 {
	width: 41.66666667%;
}

.col-md-4 {
	width: 33.33333333%;
}

.col-md-3 {
	width: 25%;
}

.col-md-2 {
	width: 16.66666667%;
}

.col-md-1 {
	width: 8.33333333%;
}

.col-md-pull-12 {
	right: 100%;
}

.col-md-pull-11 {
	right: 91.66666667%;
}

.col-md-pull-10 {
	right: 83.33333333%;
}

.col-md-pull-9 {
	right: 75%;
}

.col-md-pull-8 {
	right: 66.66666667%;
}

.col-md-pull-7 {
	right: 58.33333333%;
}

.col-md-pull-6 {
	right: 50%;
}

.col-md-pull-5 {
	right: 41.66666667%;
}

.col-md-pull-4 {
	right: 33.33333333%;
}

.col-md-pull-3 {
	right: 25%;
}

.col-md-pull-2 {
	right: 16.66666667%;
}

.col-md-pull-1 {
	right: 8.33333333%;
}

.col-md-pull-0 {
	right: auto;
}

.col-md-push-12 {
	left: 100%;
}

.col-md-push-11 {
	left: 91.66666667%;
}

.col-md-push-10 {
	left: 83.33333333%;
}

.col-md-push-9 {
	left: 75%;
}

.col-md-push-8 {
	left: 66.66666667%;
}

.col-md-push-7 {
	left: 58.33333333%;
}

.col-md-push-6 {
	left: 50%;
}

.col-md-push-5 {
	left: 41.66666667%;
}

.col-md-push-4 {
	left: 33.33333333%;
}

.col-md-push-3 {
	left: 25%;
}

.col-md-push-2 {
	left: 16.66666667%;
}

.col-md-push-1 {
	left: 8.33333333%;
}

.col-md-push-0 {
	left: auto;
}

.col-md-offset-12 {
	margin-left: 100%;
}

.col-md-offset-11 {
	margin-left: 91.66666667%;
}

.col-md-offset-10 {
	margin-left: 83.33333333%;
}

.col-md-offset-9 {
	margin-left: 75%;
}

.col-md-offset-8 {
	margin-left: 66.66666667%;
}

.col-md-offset-7 {
	margin-left: 58.33333333%;
}

.col-md-offset-6 {
	margin-left: 50%;
}

.col-md-offset-5 {
	margin-left: 41.66666667%;
}

.col-md-offset-4 {
	margin-left: 33.33333333%;
}

.col-md-offset-3 {
	margin-left: 25%;
}

.col-md-offset-2 {
	margin-left: 16.66666667%;
}

.col-md-offset-1 {
	margin-left: 8.33333333%;
}

.col-md-offset-0 {
	margin-left: 0;
}

.dv-chxh.tal-c label {
	display: block;
	margin-bottom: unset;
}

.f-bold {
	font-weight: bold !important;
}

label {
    word-break: break-word;
}
label.tick-x.ct0 {
text-align: center;
    border: solid 1px #333;
    font-weight: bold !important;
    min-width: 15px;
    max-height: 15px;
    margin-right: 5px;
    line-height: 14px;
    display: inline-block;
}
input[type="text"] {
    border-color: #eee !important;
}
.parent-ctrl-2 label.lbl-title-ctrl-2 {
    color:  #333 !important;
}
.dv-title {
    width: 100%;
    float: left;
}
.div-ngay-nhan {
    height: 120px;
}
label.comment-label {
    font-weight: bold !important;
    margin-top: 15px;
    font-style: italic;
}
.dv-mau-so div {
    vertical-align: middle;
    display: table-cell;
}
label.txt-ten-tkhai {
    padding-top: 20px;
}

.dv-chxh {
    height: 120px;
}
.dv-mau-so {
    height: 120px;
    display: table;
}
.mst-ghi-child {
    width: 90%;
    margin: 0 auto;
    border: solid 1px #444;
    padding-bottom: 15px !important;
}

.dv-mst-cqt-ghi {
    border: 0px !important;
}
.dv-ngay-nhan span {
    border-top: 0px;
}
.dv-mst-cqt-ghi .lbl-cqt-ghi {
    padding-left: 0px;
}
.ct0 {
    margin: 5px 0px;
    text-align: center;
}

.ct0 span {
    margin: 5px 0px 0px 0px;
}
label.lbl-mst-cqt-ghi {
    padding-right: 20px !important;
    font-size: 12px;
}
.div-tkhai-xslt.col-md-12 {
    padding: 0px 15px;
}
.parent-100 {
	margin-top: 15px;
    border: solid 1px #444;
    padding: 5px 0px 0px 0px;
}
.parent-50 {
	margin-top: 10px;
    border: solid 1px #444;
    padding: 5px 0px 0px 0px;
}
label.parent-label {
    width: 100%;
    font-weight: bold !important;
   
} 
label.content-label {
    padding: 0px 10px;
    margin-bottom: 0px;
    padding-top: 5px;
    min-height: 24px;
}
span.content-span{
	width: 100%;
    display: inline-block;
        padding: 0px 10px;
    margin-bottom: 0px;
    padding-top: 5px;
    min-height: 24px;
    border-bottom: solid 1px #444;
}
div span.content-span:last-child {
    border-bottom: 0px;
}
.parent-50 label.content-label {
    width: 100%;
    border-bottom: solid 1px #444;
}
.parent-50 label.content-label:last-child {
    border: 0px;
}
.div-tkhai-xslt div {
    padding-right: 0px;
    padding-left: 0px;
}
span.content-label-child {
    padding-left: 0px;
}
.parent-50.l-div {
    width: 100%;
    margin-right: 1%;
}
.parent-50.r-div {
    width: 49%;
    margin-left: 1%;
}
i {
    font-weight: normal;
}
label.parent-label.two-line {
    min-height: 37px;
}
label.parent-label.three-line {
    min-height: 55px;
}

label.content-label.two-line {
    min-height: 37px;
}
label.content-label.three-line {
    min-height: 55px;
}
label.content-label-lvl2 {
    width: 100%;
    padding: 0px 20px;
}
span.check-span {
    padding-left: 0;
}
.ct8-label{
	border-left: solid 1px #444;
    padding-left: 10px;
}
label.check-content {
    display: inline;
}

.parent-50.no-b2 label.content-label {
    border-right: solid 1px #444;
    border-left: solid 1px #444;
}

.parent-50.no-b2 label.content-label:last-child {
    border-bottom: solid 1px #444;
}
span.list-check span.check-span {
    margin-bottom: 10px;
}
.no-b {
    border-bottom: 0px !important;
}
.no-b2 {
    border: 0px !important;
}
span.content-span-lvl3 {
    width: 100%;
    display: inline-block;
    padding: 5px 20px;
}
span.span-mst span {
    width: 25px !important;
    height: 25px !important;
    display: inline-block;
    border: solid 1px #555;
    text-align: center;
    line-height: 25px;
    
}
label.content-label-lvl2 {
    min-height: 18px;
}
.chu-ky-div {
    text-align: center;
    padding: 10px 25px;
}

.chu-ky-div label.ngay, .comment-ky {
    font-style: italic;
}

.chu-ky-div label.content-ky {
    font-weight: bold !important;
    width: 100%;
}

.chu-ky-div {
    padding: 10px 25px !important;
}
.ct-l-margin label.content-label-lvl2 {
    padding-bottom: 5px;
}
.parent-50.no-b2 label.parent-label.no-b {
    padding-bottom: 0px !important;
    margin-bottom: 0px;
}
.col-md-12.sparent {
    padding-bottom: 0px !important;
}

.ngay_nhan {
    padding:0px;
    background: white;
    border: 1px solid black;
    width: 20px;
    align: center;
}
.ngay_nhan1 {
    padding:0px;
    background: white;
    border: 1px solid black;
    width: 20px;
    align: left;
}
.parent-label1 {
    width: 100%;
    font-weight: bold !important;
    border-bottom: solid 1px #444;
   
}



</style>
   <xsl:if test="not(normalize-space($tkchinh/CT8/soDinhDanh) != '' and $tkchinh/CT8/ct8b_maQuocTich = 'VN')"/><xsl:if test="normalize-space($tkchinh/CT8/soDinhDanh) != '' and $tkchinh/CT8/ct8b_maQuocTich = 'VN'"/><div class="ndungtkhai_div">
	<table class="ttinnnt_table">
	<tr><td>
	<div class="col-md-12 parent-div">
	<div class="dv-title">
				<!-- Left title -->
				<!--<div class="col-md-3">
				
						<label class="lbl-cbt">Dành cho cơ quan thuế ghi</label>
						    <br data-ix-endtag="1"/>
							<label class="lbl-ngay-nhan">Ngày nhận tờ khai</label>
							<table >
							<tr>
							 <td data-ix-endtag="1"/>
							 <td class="ngay_nhan">&#160;</td>
							 <td class="ngay_nhan">&#160;</td>
							 <td class="ngay_nhan">&#160;</td>
							 <td class="ngay_nhan">&#160;</td>
							 <td class="ngay_nhan">&#160;</td>
							 <td class="ngay_nhan">&#160;</td>
							  <td data-ix-endtag="1"/>
							</tr>
							</table>
							
						<label class="lbl-noi-nhan">Nơi nhận:................
						</label>
				
				</div>-->
				<!-- /Title left -->

				<!-- Center title -->
				<div class="col-md-12">
				  <table>
				   <tr>
						<td style="width:75%;text-align:center">
							<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
							<br/>-------------------------
			            </td>
						<td style="width:25% ; vertical-align: top;" rowSpan="5" align="top">
							<div class="bieu_mau_div">
								<div>Mẫu số: <b>03-ĐKT</b>
									<br/>
									<span class="mtatentkhai" style="font-size:9pt"><i>(Kèm theo Thông tư số 90/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính)</i> </span>
								</div>
							</div>
						</td>
					</tr>
					<tr>
						<td class="tentkhai">
							TỜ KHAI ĐĂNG KÝ THUẾ						
							
						</td>
						
					</tr>
					<tr>
						<td>							
							<i>(Dùng cho người nộp thuế là hộ gia đình, cá nhân kinh doanh)</i>
						</td>
					</tr>
				  </table>
				  <br/>
				</div>
				<!-- /Center title -->
				
						<div style="width: 100%; padding: 5px 0px 0px 0px !important;">
							<table style="width: 100%; border-collapse: collapse; border: none;">

								<tr>
									<td style="width: 25px; border: none;">
										<input type="checkbox" disabled="disabled">
											<xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/hoGiaDinh = 'true'             or HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/hoGiaDinh = '1'">
												<xsl:attribute name="checked">checked</xsl:attribute>
											</xsl:if>
										</input>
									</td>
									<td class="align-l" style="border: none;">
										Hộ gia đình kinh doanh
									</td>
								</tr>

								<tr>
									<td style="width: 25px; border: none;">
										<input type="checkbox" disabled="disabled">
											<xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/caNhanKD = 'true'             or HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/caNhanKD = '1'">
												<xsl:attribute name="checked">checked</xsl:attribute>
											</xsl:if>
										</input>
									</td>
									<td class="align-l" style="border: none;">
										Cá nhân kinh doanh
									</td>
								</tr>

								<tr>
									<td style="width: 25px; border: none;">
										<input type="checkbox" disabled="disabled">
											<xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/caNhanKD_BienGioi = 'true'             or HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/caNhanKD_BienGioi = '1'">
												<xsl:attribute name="checked">checked</xsl:attribute>
											</xsl:if>
										</input>
									</td>
									<td class="align-l" style="border: none;">
										Cá nhân kinh doanh của nước có chung đường biên giới đất liền với Việt Nam
										thực hiện hoạt động mua bán, trao đổi hàng hóa tại chợ biên giới,
										chợ cửa khẩu, chợ trong khu kinh tế cửa khẩu
									</td>
								</tr>

							</table>
						</div>				
				
				
				
			</div>
			<br/>
			<br/>
			<br/>
			<br/>
			
		</div>
		<tr>
							<td>
								<div>
								<div>
								<br/>
								
										<label class="parent-label">
										I. Thông tin cá nhân/đại diện hộ gia đình:
										<label class="content-label"/>
										</label>
									</div> 
									<br/>
                                 <div>
										<label class="parent-label">
										&lt;Trường hợp cá nhân/đại diện hộ gia đình là người có quốc tịch Việt Nam có thông tin trong Cơ sở dữ liệu quốc gia về dân cư&gt;:
										<label class="content-label"/>
										</label>
									</div> 									
									<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
										
										1. Họ và tên:
										<label class="content-label">
										<xsl:if test="normalize-space($tkchinh/CT8/soDinhDanh) != '' and $tkchinh/CT8/ct8b_maQuocTich = 'VN'">
										<xsl:value-of select="$tkchinh/CT6/ct6a_ten"/>
										</xsl:if>
										</label>
										
									</div>  
									<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
										
										2. Ngày, tháng, năm sinh:
										<label class="content-label">
										<xsl:if test="normalize-space($tkchinh/CT8/soDinhDanh) != '' and $tkchinh/CT8/ct8b_maQuocTich = 'VN'">
										<xsl:value-of select="ihtkk:stringDatetime($tkchinh/CT8/ct8a_ngaySinh,'dd/mm/yyyy')"/>
										</xsl:if>
										</label>
										
									</div> 
									<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
										
										3. Số định danh cá nhân:
										<label class="content-label">
										<xsl:if test="normalize-space($tkchinh/CT8/soDinhDanh) != '' and $tkchinh/CT8/ct8b_maQuocTich = 'VN'">
							<xsl:value-of select="$tkchinh/CT8/soDinhDanh"/>
							</xsl:if>
										</label>
										
									</div> 
									
									<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
										
										4. Điện thoại liên hệ:
										<label class="content-label">
										<xsl:if test="normalize-space($tkchinh/CT8/soDinhDanh) != '' and $tkchinh/CT8/ct8b_maQuocTich = 'VN'">
										<xsl:value-of select="$tkchinh/CT6/CT6D/ct6d_dienThoai"/>
										</xsl:if>
										</label>
										
									</div> 
									<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
										
										5. Email
										<label class="content-label">
										<xsl:if test="normalize-space($tkchinh/CT8/soDinhDanh) != '' and $tkchinh/CT8/ct8b_maQuocTich = 'VN'">
										<xsl:value-of select="$tkchinh/CT6/CT6D/ct6d_email"/>
										</xsl:if>
										</label>
										
									</div> 
									<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
										
										6. Số định danh cá nhân đã cấp trước đó (trong trường hợp cá nhân được xác lập lại số định danh cá nhân):
										<label class="content-label">
										<xsl:value-of select="$tkchinh/CT8/soDinhDanhCu"/>
										</label>
										
									</div> 
									<br/>
											<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
												7. Số tài khoản ngân hàng:

												<table class="bank-account-table" style="width:100%; border-collapse:collapse; margin:5px 0 10px 0;">

													<tr>
														<th style="border:1px solid #000; padding:5px; width:8%; text-align:center; font-size:12px; font-weight:bold;">
															STT
														</th>
														<th style="border:1px solid #000; padding:5px; width:27%; text-align:center; font-size:12px; font-weight:bold;">
															Số tài khoản ngân hàng
														</th>
														<th style="border:1px solid #000; padding:5px; width:30%; text-align:center; font-size:12px; font-weight:bold;">
															Tên chủ tài khoản
														</th>
														<th style="border:1px solid #000; padding:5px; width:35%; text-align:center; font-size:12px; font-weight:bold;">
															Tên ngân hàng
														</th>
													</tr>

													<xsl:choose>

														<!-- Có đủ điều kiện và có dữ liệu tài khoản -->
														<xsl:when test="normalize-space($tkchinh/CT8/soDinhDanh) != ''                   and $tkchinh/CT8/ct8b_maQuocTich = 'VN'                   and $tkchinh/taiKhoanNH_DaiDien_HoGD/ChiTiet_TaiKhoanNH">

															<xsl:for-each select="$tkchinh/taiKhoanNH_DaiDien_HoGD/ChiTiet_TaiKhoanNH">
																<tr>
																	<td style="border:1px solid #000; padding:5px; text-align:center;">
																		<xsl:value-of select="position()"/>
																	</td>

																	<td style="border:1px solid #000; padding:5px;">
																		<xsl:value-of select="soTKNganHang"/>
																	</td>

																	<td style="border:1px solid #000; padding:5px;">
																		<xsl:value-of select="tenChuTK"/>
																	</td>

																	<td style="border:1px solid #000; padding:5px;">
																		<xsl:value-of select="tenNganHang"/>
																	</td>
																</tr>
															</xsl:for-each>

														</xsl:when>

														<!-- Không đủ điều kiện hoặc không có dữ liệu -->
														<xsl:otherwise>
															<tr>
																<td style="border:1px solid #000; padding:4px; text-align:center; height:25px;">
																	1
																</td>

																<td style="border:1px solid #000; padding:5px; height:18px;"/>

																<td style="border:1px solid #000; padding:5px; height:18px;"/>

																<td style="border:1px solid #000; padding:5px; height:18px;"/>
															</tr>
														</xsl:otherwise>

													</xsl:choose>

												</table>
											</div>
									<div>
										<label class="parent-label">
										&lt;Trường hợp cá nhân là người có quốc tịch nước ngoài hoặc là người có quốc tịch Việt Nam đang sống tại nước ngoài không có số định danh cá nhân&gt;:
										<label class="content-label"/>
										</label>
									</div> 
									
									<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
										
										1. Họ và tên:
										<label class="content-label">
										<xsl:if test="normalize-space($tkchinh/CT8/soDinhDanh) = '' or $tkchinh/CT8/ct8b_maQuocTich != 'VN'">
										<xsl:value-of select="$tkchinh/CT6/ct6a_ten"/>
										</xsl:if>
										</label>
										
									</div>  
									<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
										
										2. Ngày, tháng, năm sinh:
										<label class="content-label">
										<xsl:if test="normalize-space($tkchinh/CT8/soDinhDanh) = '' or $tkchinh/CT8/ct8b_maQuocTich != 'VN'">
										<xsl:value-of select="ihtkk:stringDatetime($tkchinh/CT8/ct8a_ngaySinh,'dd/mm/yyyy')"/>
										</xsl:if>
										</label>
										
									</div> 
									
									<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
										
										3. Giới tính:
										<label class="content-label">
										<xsl:if test="$tkchinh/CT8/maGioiTinh= '2'"> [x]
								</xsl:if><xsl:if test="$tkchinh/CT8/maGioiTinh != '2'"> [ ]
								</xsl:if>
								Nam                 
								<xsl:if test="$tkchinh/CT8/maGioiTinh= '1'"> [x]
								</xsl:if><xsl:if test="$tkchinh/CT8/maGioiTinh!= '1'"> [ ]
								</xsl:if>
								Nữ 
										</label>
										
									</div> 
									
									<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
										
										4. Quốc tịch:
										<label class="content-label">
										<xsl:value-of select="$tkchinh/CT8/ct8b_tenQuocTich"/>
										</label>
										
									</div> 
									
									<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
										5. Giấy tờ pháp lý (kê khai một trong các loại giấy tờ), số định danh cá nhân:
										<label class="content-label"/>
									
									
									<label class="parent-label two-line">			
										<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
											<label class="content-label" style="border-bottom: solid 1px #fff;">
												- Số Hộ chiếu:
												
												<xsl:if test="$tkchinh/CT8/TTinGiayTo[2]/ct8_ma = '1020'">
												<xsl:value-of select="$tkchinh/CT8/TTinGiayTo[2]/ct8_soGiayTo"/>
												</xsl:if>
												
											</label>
									    
									    
									    	<label class="content-label">         
												<span class="content-label-child">
													Ngày cấp:
													<xsl:if test="$tkchinh/CT8/TTinGiayTo[2]/ct8_ma = '1020'">
													<xsl:value-of select="ihtkk:stringDatetime($tkchinh/CT8/TTinGiayTo[2]/ct8_ngayCap,'dd/mm/yyyy')"/>
													</xsl:if>
												</span>        
												<span class="content-label-child">
													Nơi cấp:
													<xsl:if test="$tkchinh/CT8/TTinGiayTo[2]/ct8_ma = '1020'">
													<xsl:value-of select="$tkchinh/CT8/TTinGiayTo[2]/ct8_noiCap_ten"/>
													</xsl:if>
												</span>
											</label>
												</div>							
									</label>
									
									<label class="parent-label two-line">
									    <div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
										   <label class="content-label" style="border-bottom: solid 1px #fff;">
												- Số giấy thông hành:
												<xsl:if test="$tkchinh/CT8/TTinGiayTo[3]/ct8_ma= '1040'">
												<xsl:value-of select="$tkchinh/CT8/TTinGiayTo[3]/ct8_soGiayTo"/>
												</xsl:if>
											</label>
									    
										
											<label class="content-label">       
												<span class="content-label-child">
													Ngày cấp:
													<xsl:if test="$tkchinh/CT8/TTinGiayTo[3]/ct8_ma= '1040'">
													<xsl:value-of select="ihtkk:stringDatetime($tkchinh/CT8/TTinGiayTo[3]/ct8_ngayCap,'dd/mm/yyyy')"/>
													</xsl:if>
												</span>        
												<span class="content-label-child">
													Nơi cấp:
													<xsl:if test="$tkchinh/CT8/TTinGiayTo[3]/ct8_ma= '1040'">
													<xsl:value-of select="$tkchinh/CT8/TTinGiayTo[3]/ct8_noiCap_ten"/>
													</xsl:if>
												</span>
											</label>
										</div>										
									</label>
									<label class="parent-label two-line">
									    <div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
											<label class="content-label" style="border-bottom: solid 1px #fff;">
												- Số CMND biên giới:
												<xsl:if test="$tkchinh/CT8/TTinGiayTo[4]/ct8_ma = '1070'">
												<xsl:value-of select="$tkchinh/CT8/TTinGiayTo[4]/ct8_soGiayTo"/>
												</xsl:if>
											</label>
										
											<label class="content-label">          
												<span class="content-label-child">
													Ngày cấp:
													<xsl:if test="$tkchinh/CT8/TTinGiayTo[4]/ct8_ma = '1070'">
													<xsl:value-of select="ihtkk:stringDatetime($tkchinh/CT8/TTinGiayTo[4]/ct8_ngayCap,'dd/mm/yyyy')"/>
													</xsl:if>
												</span>        
												<span class="content-label-child">
													Nơi cấp:
													<xsl:if test="$tkchinh/CT8/TTinGiayTo[4]/ct8_ma = '1070'">
													<xsl:value-of select="$tkchinh/CT8/TTinGiayTo[4]/ct8_noiCap_ten"/>
													</xsl:if>
												</span>
											</label>
										</div>
									</label>
									<label class="parent-label two-line">
									    <div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
											<label class="content-label" style="border-bottom: solid 1px #fff;">
												- Số Giấy tờ chứng thực cá nhân khác:
												<xsl:if test="$tkchinh/CT8/TTinGiayTo[1]/ct8_ma = '3000'">
												<xsl:value-of select="$tkchinh/CT8/TTinGiayTo[1]/ct8_soGiayTo"/>
												</xsl:if>
											</label>
										
											<label class="content-label">       
												<span class="content-label-child">
													Ngày cấp:
													<xsl:if test="$tkchinh/CT8/TTinGiayTo[1]/ct8_ma = '3000'">
											
													<xsl:value-of select="ihtkk:stringDatetime($tkchinh/CT8/TTinGiayTo[1]/ct8_ngayCap,'dd/mm/yyyy')"/>
													</xsl:if>
												</span>        
												<span class="content-label-child">
													Nơi cấp:
													<xsl:if test="$tkchinh/CT8/TTinGiayTo[1]/ct8_ma = '3000'">
													<xsl:value-of select="$tkchinh/CT8/TTinGiayTo[1]/ct8_noiCap_ten"/>
													</xsl:if>
												</span>
											</label>
										</div>
										
									</label>
									</div> 
									
									<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
											<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
												  
												<label class="content-label" style="border-bottom: solid 1px #fff;">
												- Số định danh cá nhân (nếu đã được cấp tài khoản định danh điện tử VNeid):
												<xsl:if test="normalize-space($tkchinh/CT8/soDinhDanh) != '' and $tkchinh/CT8/ct8b_maQuocTich != 'VN'"><xsl:value-of select="$tkchinh/CT8/soDinhDanh"/></xsl:if></label>
											</div>
										6. Địa chỉ thường trú:
										<label class="content-label"/>
									 
									<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
										  Số nhà, ngách, hẻm, ngõ, đường/phố, tổ/xóm/ấp/thôn:
										<label class="content-label">
										<xsl:value-of select="$tkchinh/CT6/CT6B/ct6b_soNha"/>
										</label>
									</div> 
									<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
										  Xã/Phường/Đặc khu:
										<label class="content-label">
										<xsl:value-of select="$tkchinh/CT6/CT6B/ct6b_tenPhuong"/>
										</label>
									</div> 
									<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
										  Tỉnh/Thành phố trực thuộc trung ương:
										<label class="content-label">
										<xsl:value-of select="$tkchinh/CT6/CT6B/ct6b_tenTinh"/>
										</label>
									</div> 
									</div>
									<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
										7. Địa chỉ hiện tại:
										<label class="content-label"/>
									
									<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
										  Số nhà, ngách, hẻm, ngõ, đường/phố, tổ/xóm/ấp/thôn:
										<label class="content-label">
										<xsl:value-of select="$tkchinh/CT6/CT6C/ct6c_soNha"/>
										</label>
									</div> 
									<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
										  Xã/Phường/Đặc khu:
										<label class="content-label">
										<xsl:value-of select="$tkchinh/CT6/CT6C/ct6c_tenPhuong"/>
										</label>
									</div> 
									<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
										  Tỉnh/Thành phố trực thuộc trung ương:
										<label class="content-label">
										<xsl:value-of select="$tkchinh/CT6/CT6C/ct6c_tenTinh"/>
										</label>
									</div> 
									</div> 
									<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
										8. Thông tin khác:
										<label class="content-label"/>
									
									<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
										  8a. Điện thoại liên hệ:
										<label class="content-label">
										
										<xsl:if test="$tkchinh/CT8/TTinGiayTo[5]/ct8_ma!= '2080'">
										<xsl:value-of select="$tkchinh/CT6/CT6D/ct6d_dienThoai"/>
										</xsl:if>
										</label>
									</div> 
									<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
										  8b. Email:
										<label class="content-label">
										<xsl:if test="$tkchinh/CT8/TTinGiayTo[5]/ct8_ma!= '2080'">
										<xsl:value-of select="$tkchinh/CT6/CT6D/ct6d_email"/>
										</xsl:if>
										</label>
									</div> 
									 
									</div> 
											<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
												9. Số tài khoản ngân hàng:

												<table class="bank-account-table" style="width:100%; border-collapse:collapse; margin:5px 0 10px 0;">

													<tr>
														<th style="border:1px solid #000; padding:5px; width:8%; text-align:center; font-size:12px; font-weight:bold;">
															STT
														</th>
														<th style="border:1px solid #000; padding:5px; width:27%; text-align:center; font-size:12px; font-weight:bold;">
															Số tài khoản ngân hàng
														</th>
														<th style="border:1px solid #000; padding:5px; width:30%; text-align:center; font-size:12px; font-weight:bold;">
															Tên chủ tài khoản
														</th>
														<th style="border:1px solid #000; padding:5px; width:35%; text-align:center; font-size:12px; font-weight:bold;">
															Tên ngân hàng
														</th>
													</tr>

													<xsl:choose>

														<!-- Có đủ điều kiện và có dữ liệu tài khoản -->
														<xsl:when test="normalize-space($tkchinh/CT8/soDinhDanh) = ''                                      and $tkchinh/taiKhoanNH_DaiDien_HoGD/ChiTiet_TaiKhoanNH">

															<xsl:for-each select="$tkchinh/taiKhoanNH_DaiDien_HoGD/ChiTiet_TaiKhoanNH">
																<tr>
																	<td style="border:1px solid #000; padding:5px; text-align:center;">
																		<xsl:value-of select="position()"/>
																	</td>

																	<td style="border:1px solid #000; padding:5px;">
																		<xsl:value-of select="soTKNganHang"/>
																	</td>

																	<td style="border:1px solid #000; padding:5px;">
																		<xsl:value-of select="tenChuTK"/>
																	</td>

																	<td style="border:1px solid #000; padding:5px;">
																		<xsl:value-of select="tenNganHang"/>
																	</td>
																</tr>
															</xsl:for-each>

														</xsl:when>

														<!-- Không đủ điều kiện hoặc không có dữ liệu -->
														<xsl:otherwise>
															<tr>
																<td style="border:1px solid #000; padding:5px; text-align:center; height:18px;">
																	1
																</td>

																<td style="border:1px solid #000; padding:5px; height:18px;"/>

																<td style="border:1px solid #000; padding:5px; height:18px;"/>

																<td style="border:1px solid #000; padding:5px; height:18px;"/>
															</tr>
														</xsl:otherwise>

													</xsl:choose>

												</table>
											</div>
									<br/>
									<div>
										<label class="parent-label">
											II. Thông tin tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế (nếu có):
										</label>
									</div>							
									<div>
										<label class="content-label">
											1. Tên:
											<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
										</label>
									</div>
									<div>
										<label class="content-label">
											2. Mã số thuế:  
											<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
										</label>
									</div>
									<div>
										<label class="content-label">
											<span class="content-label-child">
												3. Hợp đồng dịch vụ làm thủ tục về thuế: Số: 
												<xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
											</span>
											<span class="content-label-child">                           
												ngày:
												<xsl:value-of select="ihtkk:stringDatetime($ttkthue/DLyThue/ngayKyHDDLyThue, 'dd/mm/yyyy')"/>
											</span>
										</label>
									</div>
									<br/>
									<div>
										<label class="parent-label">
											III. Thông tin về hoạt động kinh doanh:
										</label>
									</div>	
																		
									<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
										
										1. Tên cửa hàng/thương hiệu:
										<label class="content-label">
											<xsl:value-of select="$tkchinh/tenCuaHang"/>
										</label>
									</div>
									<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
									
										2. Địa chỉ trụ sở:
										<label class="content-label"/>
									 
									<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
										  Số nhà, ngách, hẻm, ngõ, đường/phố, tổ/xóm/ấp/thôn:
										<label class="content-label">
										<xsl:value-of select="$tkchinh/CT4/ct4a_soNha"/>
										</label>
									</div> 
									<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
										  Xã/Phường/Đặc khu:
										<label class="content-label">
										<xsl:value-of select="$tkchinh/CT4/ct4b_tenPhuong"/>
										</label>
									</div> 
									<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
										  Tỉnh/Thành phố trực thuộc trung ương:
										<label class="content-label">
										<xsl:value-of select="$tkchinh/CT4/ct4d_tenTinh"/>
										</label>
									</div> 
									<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
										<label class="content-label">
											<span class="content-label-child">
												Điện thoại (nếu có) 
												<xsl:value-of select="$tkchinh/CT4/ct4d_dienThoai"/>
											</span>
											<span class="content-label-child">                           
												Fax (Nếu có)
												<xsl:value-of select="$tkchinh/CT4/ct4d_fax"/>
											</span>
											<span class="content-label-child">                           
												Email(Nếu có)
												<xsl:value-of select="$tkchinh/CT4/ct4d_email"/>
											</span>
										</label>
									</div>
									</div>
									<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
										
										3. Địa chỉ nhận thông báo thuế (chỉ kê khai nếu địa chỉ nhận thông báo thuế khác địa chỉ trụ sở):
										<label class="content-label"/>
									
									<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
										  Số nhà, ngách, hẻm, ngõ, đường/phố, tổ/xóm/ấp/thôn:
										<label class="content-label">
										<xsl:value-of select="$tkchinh/CT5/ct5a_soNha"/>
										</label>
									</div> 
									<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
										  Xã/Phường/Đặc khu:
										<label class="content-label">
										<xsl:value-of select="$tkchinh/CT5/ct5b_tenPhuong"/>
										</label>
									</div> 
									<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
										  Tỉnh/Thành phố trực thuộc trung ương:
										<label class="content-label">
										<xsl:value-of select="$tkchinh/CT5/ct5d_tenTinh"/>
										</label>
									</div> 
									<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
										<label class="content-label">
											<span class="content-label-child">
												Điện thoại (nếu có): 
												<xsl:value-of select="$tkchinh/CT5/ct5d_dienThoai"/>
											</span>
											<span class="content-label-child">                           
												Fax (Nếu có):
												<xsl:value-of select="$tkchinh/CT5/ct5d_fax"/>
											</span>
											<span class="content-label-child">                           
												Email(Nếu có):
												<xsl:value-of select="$tkchinh/CT5/ct5d_email"/>
											</span>
										</label>
									</div>
									</div> 
									<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
										4. Ngành nghề kinh doanh:
										<table style="width:100%; border-collapse:collapse; margin:5px 0 10px 0;">
												<tr>
													<th style="border:1px solid #000; padding:4px; width:8%; text-align:center; font-size:12px; font-weight:bold;">
														STT
													</th>

													<th style="border:1px solid #000; padding:4px; width:72%; text-align:center; font-size:12px; font-weight:bold;">
														Ngành nghề kinh doanh
													</th>

													<th style="border:1px solid #000; padding:4px; width:20%; text-align:center; font-size:12px; font-weight:bold;">
														Ngành chính
													</th>
												</tr>

												<xsl:for-each select="$tkchinh/CT10/ChiTietNganhNghe">
													<tr>
														<!-- STT -->
														<td style="border:1px solid #000; padding:3px; text-align:center; vertical-align:middle;">
															<xsl:value-of select="position()"/>
														</td>

														<!-- Ngành nghề kinh doanh -->
														<td style="border:1px solid #000; padding:3px; vertical-align:middle;">
															<xsl:value-of select="ct10_ma"/>

															<xsl:if test="string-length(normalize-space(ct10_ma)) &gt; 0                      and string-length(normalize-space(ct10_ten)) &gt; 0">
																<xsl:text> - </xsl:text>
															</xsl:if>

															<xsl:value-of select="ct10_ten"/>
														</td>

														<!-- Ngành chính -->
														<td style="border:1px solid #000; padding:3px; text-align:center; vertical-align:middle;">
															<xsl:choose>
																<xsl:when test="nganhNgheChinh = 'true' or nganhNgheChinh = 'True'">
																	<span style="font-size:16px;">☑</span>
																</xsl:when>

																<xsl:otherwise>
																	<span style="font-size:16px;">☐</span>
																</xsl:otherwise>
															</xsl:choose>
														</td>
													</tr>
												</xsl:for-each>
											</table>
									</div>
									<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
										5. Ngày bắt đầu hoạt động:
										<label class="content-label">
										<xsl:value-of select="ihtkk:stringDatetime($tkchinh/ct11,'dd/mm/yyyy')"/>
										</label>
									</div> 

									<div class="col-md-12" style="padding: 0px 0px 0px 10px !important;">
									6. Số tài khoản ngân hàng:
								<table class="bank-account-table" style="width:100%; border-collapse:collapse; margin:5px 0 10px 0;">
									<tr>
										<th style="border:1px solid #000; padding:5px; width:8%; text-align:center;font-size:12px; font-weight:bold;">STT</th>
										<th style="border:1px solid #000; padding:5px; width:27%; text-align:center;font-size:12px; font-weight:bold;">Số tài khoản ngân hàng</th>
										<th style="border:1px solid #000; padding:5px; width:30%; text-align:center;font-size:12px; font-weight:bold;">Tên chủ tài khoản</th>
										<th style="border:1px solid #000; padding:5px; width:35%; text-align:center;font-size:12px; font-weight:bold;">Tên ngân hàng</th>
									</tr>
									<xsl:for-each select="$tkchinh/taiKhoanNH_HoatDongKD/ChiTiet_TaiKhoanNH">
										<tr>
											<td style="border:1px solid #000; padding:5px; text-align:center;"><xsl:value-of select="position()"/></td>
											<td style="border:1px solid #000; padding:5px;"><xsl:value-of select="soTKNganHang"/></td>
											<td style="border:1px solid #000; padding:5px;"><xsl:value-of select="tenChuTK"/></td>
											<td style="border:1px solid #000; padding:5px;"><xsl:value-of select="tenNganHang"/></td>
										</tr>
									</xsl:for-each>
								</table>
									</div>
									
								
									
									
									
									
									
					
			
									
								</div>
							</td>
						</tr>
		
							
			
			
			
		</td></tr>
		<tr>
			<td>	  	
			<xsl:call-template name="tkhaiFooter_03DKT">   
			</xsl:call-template>
			<div id="sigDiv"/>
			</td>
		</tr>	
</table>
</div>
</xsl:template>		
</xsl:stylesheet>