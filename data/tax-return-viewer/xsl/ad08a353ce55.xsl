<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="BieuNguDatNuoc_BCTC133_B01a">
		<xsl:param name="mauTKhai_"/>
		<xsl:param name="moTaBieuMau_"/>
		<xsl:param name="ttkthue_"/>
		<xsl:param name="ghuchuTK_"/>
		<tr>
			<td style="width:80%;text-align:center">
				<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
				<br/>-------------------------
            </td>
			<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
				<div class="bieu_mau_div">
					<div>Mẫu số: <b>
							<xsl:value-of select="$mauTKhai_"/>
						</b>
						<br/>
						<span class="mtatentkhai" style="font-size:9pt">(<xsl:value-of select="$moTaBieuMau_"/>) </span>
					</div>
				</div>
			</td>
		</tr>
		<tr>
			<td class="align-c"><b> BÁO CÁO TÌNH HÌNH TÀI CHÍNH</b></td>
		</tr>
		<tr>
			<td class="align-c"><i>Tại ngày <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay,'dd')"/>  tháng <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay,'yyyy')"/></i></td>
		</tr>
		<tr>
			<td class="mtatentkhai">
				<div style="width:80% ">
					<xsl:value-of select="$ghuchuTK_"/>
				</div>
			</td>
			<td/>
		</tr>
	</xsl:template><xsl:template name="tkhaiHeader-BCTC133_B01a">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>

		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				<xsl:call-template name="BieuNguDatNuoc_BCTC133_B01a">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="ttkthue_" select="$ttkthue"/>
					<xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
				</xsl:call-template>
				
				
				<!--
				<tr>
					<td class="align-c">
						<b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>

-->
				<tr>
					<td>
						<br/>
						<table class="ttinnnt_table">
							<tr>
								<td colspan="3">
									<b>[01] Tên người nộp thuế: </b>
									<xsl:value-of select="$ttkthue/NNT/tenNNT"/>
								</td>
							</tr>
							<tr>
								<td colspan="3">
									<b>[02] Mã số thuế: </b>
									<xsl:value-of select="$ttkthue/NNT/mst"/>
								</td>
							</tr>
							<tr>
								<td>
									<b>[03] Địa chỉ: </b>
									<xsl:value-of select="$ttkthue/NNT/dchiNNT"/>
								</td>
								<td>
									<b>[04] Quận/Huyện: </b>
									<xsl:value-of select="$ttkthue/NNT/tenHuyenNNT"/>
								</td>
								<td>
									<b>[05] Tỉnh/Thành phố: </b>
									<xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
								</td>
							</tr>
							<tr>
								<td>
									<b>[06] Điện thoại: </b>
									<xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>
								</td>
								<td>
									<b>[07] Fax: </b>
									<xsl:value-of select="$ttkthue/NNT/faxNNT"/>
								</td>
								<td>
									<b>[08] E-mail: </b>
									<xsl:value-of select="$ttkthue/NNT/emailNNT"/>
								</td>
							</tr>
						

            <tr>
				<td colspan="3"><b>BCTC đã được kiểm toán:</b> [<xsl:if test="$tkchinh/bctcDaKiemToan = 'true' or $tkchinh/bctcDaKiemToan = '1'">x</xsl:if>] </td>
			</tr>
		    <tr>
				<td colspan="3"><b>Ý kiến kiểm toán: </b>  <xsl:value-of select="$tkchinh/tenYKienKToan"/> </td>
 			</tr>										
							
						</table>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter-BCTC133">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<div class="footer_div">
		<table width="100%">
            <td class="align-c" width="33%">								
                                    <b>NGƯỜI LẬP BIỂU</b><br/>(Ký, Ghi rõ họ tên) 
							
									<br/><xsl:value-of select="$tkchinh/nguoiLapBieu"/>
									<br/>
			</td>       
			<td class="align-c" width="33%">								
                                    <b>KẾ TOÁN TRƯỞNG </b><br/>(Ký, Ghi rõ họ tên) 
									
									<br/><xsl:value-of select="$tkchinh/keToanTruong"/>
									<br/>
			</td>       
            <td class="align-c" width="33%">								
                                    <i>Lập ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayLap,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayLap,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayLap,'yyyy')"/></i><br/>
									<b>NGƯỜI ĐẠI DIỆN THEO PHÁP LUẬT</b><br/><i>(Ký, Ghi rõ họ tên, Đóng dấu) </i>
								
									<br/><xsl:value-of select="$tkchinh/nguoiDaiDienTheoPhapLuat"/>
									<br/>
			</td>
	    </table>		
				
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Ban hành theo Thông tư số 24/2017/ TT-BTC ngày 28/3/2017 của Bộ Tài chính'"/>
		 <xsl:call-template name="tkhaiHeader-BCTC133_B01a">
		 
		<xsl:with-param name="mauTKhai" select="'B01 - HTX'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	  </xsl:call-template>
		  
<!-- BÁO CÁO TÌNH HÌNH TÀI CHÍNH -->
   
<div class="ndungtkhai_div">
<div class="content">
<br/>
<div class="align-r"><i>Đơn vị tiền: đồng Việt Nam</i></div><br/>
    <table class="tkhai_table">
        <tr>
            <td class="align-c"><b>CHỈ TIÊU </b></td>
            <td class="align-c"><b>Mã số </b></td>
            <td class="align-c"><b>Thuyết minh </b></td>
            <td class="align-c"><b>Số cuối năm </b></td>
            <td class="align-c"><b>Số đầu  năm </b></td>
        </tr>
        <tr>
            <td class="align-c"><b>1</b></td>
            <td class="align-c"><b>2 </b></td>
            <td class="align-c"><b>3 </b></td>
            <td class="align-c"><b>4 </b></td>
            <td class="align-c"><b>5 </b></td>
        </tr>
<!-- Tai san -->
        <tr>
            <td class="align-c"><b>TÀI SẢN</b></td>
            <td class="align-c"><b/></td>
            <td class="align-c"><b/></td>
            <td class="align-c"><b/></td>
            <td class="align-c"><b/></td>
        </tr>
        <tr>
            <td> 1. Tiền </td>
            <td class="align-c">110</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct110"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiNam/ct110"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct110"/></td>
        </tr>
        <tr>
            <td>2. Đầu tư tài chính</td>
            <td class="align-c">120</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct120"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiNam/ct120"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct120"/></td>
        </tr>
        <tr>          
            <td>3. Các khoản phải thu</td>
            <td class="align-c">130</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct130"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiNam/ct130"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct130"/></td>
        </tr>
        <tr>
            <td><i>Trong đó: Phải thu của hoạt động tín dụng nội bộ</i></td>
            <td class="align-c"><i>137</i></td>
            <td class="align-l"><i><xsl:value-of select="$tkchinh/ThuyetMinh/ct137"/></i></td>
            <td class="align-r"><i class="number"><xsl:value-of select="$tkchinh/SoCuoiNam/ct137"/></i></td>
            <td class="align-r"><i class="number"><xsl:value-of select="$tkchinh/SoDauNam/ct137"/></i></td>
        </tr>
        <tr>   
            <td>4. Hàng tồn kho</td>
            <td class="align-c">140</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct140"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiNam/ct140"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct140"/></td>
        </tr>
        <tr>
            <td>5. Giá trị còn lại của tài sản cố định</td>
              <td class="align-c">150</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct150"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiNam/ct150"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct150"/></td>
        </tr>
        <tr>         
            <td>6. Tài sản khác</td>
             <td class="align-c">160</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct160"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiNam/ct160"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct160"/></td>
        </tr>
        <tr>
            <td>7. Dự phòng tổn thất tài sản</td>
             <td class="align-c">170</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct170"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiNam/ct170"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct170"/></td>
        </tr>
        <tr>
            <td class="align-c"><b>TỔNG CỘNG TÀI SẢN (200=110+120+130+140+150+160+170)</b></td>
            <td class="align-c"><b>200</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/ThuyetMinh/ct200"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoCuoiNam/ct200"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoDauNam/ct200"/></b></td>
        </tr>
        <tr>
            <td class="align-c"><b>NGUỒN VỐN</b></td>
            <td class="align-c"><b/></td>
            <td class="align-c"><b/></td>
            <td class="align-c"><b/></td>
            <td class="align-c"><b/></td>
        </tr>
        <tr>
            <td><b>I. Nợ phải trả (300= 310 + 320 + 330 + 340 + 350 + 360 + 370 + 380 + 390)</b></td>
            <td class="align-c"><b>300</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/ThuyetMinh/ct300"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoCuoiNam/ct300"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoDauNam/ct300"/></b></td>
        </tr>
        <tr>
            <td>1. Phải trả người bán</td>
            <td class="align-c">310</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct310"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiNam/ct310"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct310"/></td>
        </tr>
        <tr>
            <td>2. Người mua trả tiền trước</td>
            <td class="align-c">320</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct320"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiNam/ct320"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct320"/></td>
        </tr>
        <tr>
            <td>3. Thuế và các khoản phải nộp Nhà nước</td>
            <td class="align-c">330</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct330"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiNam/ct330"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct330"/></td>
        </tr>
        <tr>
            <td>4. Phải trả người lao động</td>
            <td class="align-c">340</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct340"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiNam/ct340"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct340"/></td>
        </tr>
        <tr>
            <td>5. Phải trả nợ vay</td>
            <td class="align-c">350</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct350"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiNam/ct350"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct350"/></td>
        </tr>
        <tr>
            <td>6. Phải trả khác</td>
            <td class="align-c">360</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct360"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiNam/ct360"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct360"/></td>
        </tr>
        <tr>
            <td>7. Phải trả của hoạt động tín dụng nội bộ</td>
            <td class="align-c">370</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct370"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiNam/ct370"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct370"/></td>
        </tr>
        <tr>
            <td>8. Khoản trợ cấp, hỗ trợ của Nhà nước phải hoàn lại</td>
            <td class="align-c">380</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct380"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiNam/ct380"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct380"/></td>
        </tr>
         <tr>
            <td>9. Quỹ dự phòng rủi ro tín dụng</td>
            <td class="align-c">390</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct390"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiNam/ct390"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct390"/></td>
        </tr>
         <tr>
            <td><b>II. Vốn chủ sở hữu (400=410 + 420 + 430 + 440)</b></td>
            <td class="align-c"><b>400</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/ThuyetMinh/ct400"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoCuoiNam/ct400"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoDauNam/ct400"/></b></td>
        </tr>
         <tr>
            <td>1. Vốn góp của chủ sở hữu</td>
            <td class="align-c">410</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct410"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiNam/ct410"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct410"/></td>
        </tr>
         <tr>
            <td>2. Lợi nhuận sau thuế chưa phân phối</td>
            <td class="align-c">420</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct420"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiNam/ct420"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct420"/></td>
        </tr>
         <tr>
            <td>3. Các quỹ thuộc vốn chủ sở hữu</td>
            <td class="align-c">430</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct430"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiNam/ct430"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct430"/></td>
        </tr>
         <tr>
            <td>4. Nguồn vốn nhận trợ cấp, hỗ trợ không hoàn lại của Nhà nước</td>
            <td class="align-c">440</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct440"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiNam/ct440"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct440"/></td>
        </tr>
        <tr>
            <td class="align-c"><b>TỔNG CỘNG NGUỒN VỐN (500=300+400)</b></td>
            <td class="align-c"><b>500</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/ThuyetMinh/ct500"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoCuoiNam/ct500"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoDauNam/ct500"/></b></td>
        </tr>
 </table>
 </div>	
 </div>
    <br/><br/>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>	  	
<xsl:call-template name="tkhaiFooter-BCTC133">   
</xsl:call-template>
<div id="sigDiv"/>
</td>
</tr>
</table>  
<br/><br/><br/>
		
</xsl:template>		
</xsl:stylesheet>