<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt/KTThue"/><xsl:param name="kieuKyhddt" select="$ttchunghddt/LKTThue"/><xsl:template name="tkhaiHeader-pluc04-132">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="tKhai"/>
		<xsl:param name="tenPL"/>
		<xsl:param name="tenPL1"/>
		<xsl:param name="ghiChuPL"/>
		<div class="header_div">
			<table class="ttinnnt_table">
					<tr>
					<td class="align-c" colspan="3" style="width:80%">
						<b>PHỤ LỤC IV</b>
					</td>
					</tr>
					<tr>
					<td class="align-c" colspan="3" style="width:80%">
						<i>(Kèm theo Nghị định số 132/2020/NĐ-CP ngày 05 tháng 11 năm 2020 của Chính phủ)</i>
					</td>
					</tr>
					<tr>
					<td class="bketitle" colspan="3">
						<b>
							<xsl:value-of select="$tenPL"/>
						</b>
					</td>
				</tr>
				<tr>
					<td class="bketitle" colspan="3">
						<b>
							<xsl:value-of select="$tenPL1"/>
						</b>
					</td>
				</tr>
				<tr>
					<td class="align-c" colspan="3">
						<i>
							<xsl:value-of select="$ghiChuPL"/>
						</i>
					</td>
				</tr>
				<!-- 
				<tr>
					<td class="align-c" colspan="3">
						 Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>-->
				<tr>
				<td class="align-c" colspan="3">
						<b>[01] Kỳ tính thuế: Từ <xsl:value-of select="ihtkk:stringDatetime(HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,'dd/mm/yyyy')"/> đến <xsl:value-of select="ihtkk:stringDatetime(HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay,'dd/mm/yyyy')"/></b>
					</td>
				</tr>
				<!--<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							[02] Lần đầu: [X] <b>[03] </b>Bổ sung: [&#32;]    lần thứ: [&#32;]
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							[02] Lần đầu: [&#32;] <b>[03] </b>Bổ sung: [X] lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				</tr>-->
				<tr>
					<td class="align-l">
						[01] Tên người nộp thuế:
						<xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
					<!--style:height="25"-->
				</tr>
				<tr>
					<td class="align-l">
						[02] Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				<tr>
					<td>
						[03] Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>
					</td>
				</tr>
				<tr>
					<td>
						[04] Quận/Huyện: <xsl:value-of select="$ttkthue/NNT/tenHuyenNNT"/>
					</td>
					<td colspan="2">
						[05] Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
					</td>
				</tr>
				<tr>
					<td>
						[06] Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>
					</td>
					<td>
						[07] Fax: <xsl:value-of select="$ttkthue/NNT/faxNNT"/>
					</td>
					<td>
						[08] E-mail: <xsl:value-of select="$ttkthue/NNT/emailNNT"/>
					</td>
				</tr>
				<xsl:if test="$ttkthue/DLyThue">
					<tr>
						<td class="align-l">
							[09] Tên đại lý thuế (nếu có): 
							<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
						</td>
					</tr>
					<tr>
						<td class="align-l">
							[10] Mã số thuế: <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="not($ttkthue/DLyThue)">
					<tr>
						<td class="align-l">
							[09] Tên đại lý thuế (nếu có):
						</td>
					</tr>
					<tr>
						<td class="align-l">
							[10] Mã số thuế: </td>
					</tr>
				</xsl:if>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter-03TNDN-TT80">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<br/><span>  Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./... </span>
	<div class="footer_div">
		<table>
		<tr>
				<td width="25%">
					<br/>
					<b/>
				</td>
				<td width="35%"/>
				<td width="40%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
		
			<tr>
				
				<td width="25%">
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b><br/> 					
					Họ và tên: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/> <br/> <br/>	
					Chứng chỉ hành nghề số: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<td width="35%">
				
					 <br/> <br/>
					
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="40%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="40%" style="text-align:center"/>
				</xsl:if>
			</tr>
		
			<tr>
				
				<td width="25%"/>
				<td width="35%"/>
				<td width="40%" class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
		<xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Kèm theo Nghị định số 132/2020/NĐ-CP ngày 05 tháng 11 năm 2020 của Chính phủ'"/>
		<xsl:variable name="ghiChuPL1" select="''"/>
		
	<!--start phu luc PL_GDLK2_04-->
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PL_GDLK2-04">	
		<xsl:variable name="PL04_ND132" select="HSoThueDTu/HSoKhaiThue/PLuc/PL_GDLK2-04"/>
			
		<xsl:call-template name="tkhaiHeader-pluc04-132">
		<xsl:with-param name="mauTKhai" select="'04'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'KÊ KHAI THÔNG TIN BÁO CÁO LỢI NHUẬN LIÊN QUỐC GIA'"/>
		<xsl:with-param name="ghiChuPL" select="'(Kèm theo Tờ khai quyết toán thuế thu nhập doanh nghiệp)'"/>
	  </xsl:call-template>
	  
	<div class="ndungtkhai_div">
	<div class="content">
		<div><b>MỤC I. TỔNG QUAN VỀ HOẠT ĐỘNG PHÂN BỔ THU NHẬP, THUẾ VÀ HOẠT ĐỘNG KINH DOANH THEO QUỐC GIA CƯ TRÚ</b></div>
		    <table class="tkhai_table">
							 <tr>
							   <td class="align-c" rowspan="2"><b>Quốc gia</b></td>
							   <td class="align-c" colspan="3"><b>Doanh thu</b></td>
							   <td class="align-c" rowspan="2"><b>Lợi nhuận trước thuế</b></td>
							   <td class="align-c" rowspan="2"><b>Tổng số thuế thu nhập doanh nghiệp phải nộp</b></td>
							   <td class="align-c" rowspan="2"><b>Thuế thu nhập đã nộp</b></td>
							   <td class="align-c" rowspan="2"><b>Vốn đăng ký</b></td>
							   <td class="align-c" rowspan="2"><b>Lợi nhuận lũy kế</b></td>
							   <td class="align-c" rowspan="2"><b>Số lượng nhân viên</b></td>
							   <td class="align-c" rowspan="2"><b>Tài sản hữu hình ngoại trừ tiền và các khoản tương đương tiền</b></td>
							 </tr>
							 <tr>
							   <td class="align-c"><b>Bên độc lập</b></td>
							   <td class="align-c"><b>Bên liên kết</b></td>
							   <td class="align-c"><b>Tổng</b></td>
							 </tr>
							 
							<xsl:for-each select="$PL04_ND132/Muc_I/CTiet">
									<xsl:variable name="currentRows" select="position()"/>
						<tr>
							 <td class="align-l"><xsl:value-of select="ct1_ten"/></td>
							 <td class="number align-r"><xsl:value-of select="ct2"/></td>
							 <td class="number align-r"><xsl:value-of select="ct3"/></td>
							 <td class="number align-r"><xsl:value-of select="ct4"/></td>
							 <td class="number align-r"><xsl:value-of select="ct5"/></td>
							 <td class="number align-r"><xsl:value-of select="ct6"/></td>
							 <td class="number align-r"><xsl:value-of select="ct7"/></td>
							 <td class="number align-r"><xsl:value-of select="ct8"/></td>
							 <td class="number align-r"><xsl:value-of select="ct9"/></td>
							 <td class="number align-r"><xsl:value-of select="ct10"/></td>
							 <td class="number align-r"><xsl:value-of select="ct11"/></td>
						</tr>
					</xsl:for-each>
				</table>
	    <div><b>MỤC II. DANH MỤC CÁC CÔNG TY CON CỦA TẬP ĐOÀN THEO QUỐC GIA CƯ TRÚ</b></div>
		 <table class="tkhai_table">
                             <tr>
								<td class="align-c" colspan="16"><b>Tên tập đoàn đa quốc gia:</b></td>
							</tr>							 
							 <tr>
							   <td class="align-c" rowspan="2"><b>Quốc gia</b></td>
							   <td class="align-c" rowspan="2"><b>Các công ty là đối tượng cư trú ở nước sở tại</b></td>
							   <td class="align-c" rowspan="2"><b>Quốc gia hoặc lãnh thổ đăng ký kinh doanh nếu khác với quốc gia hoặc lãnh thổ cư trú thuế</b></td>
							   <td class="align-c" colspan="13"><b>Các hoạt động kinh doanh</b></td>
							 </tr>
							 <tr>
							   <td class="align-c"><b>Nghiên cứu và phát triển</b></td>
							   <td class="align-c"><b>Nắm giữ hoặc quản lý tài sản trí tuệ</b></td>
							   <td class="align-c"><b>Mua hàng</b></td>
							   <td class="align-c"><b>Chế tạo hoặc sản xuất</b></td>
							   <td class="align-c"><b>Bán hàng, tiếp thị hoặc phân phối</b></td>
							   <td class="align-c"><b>Điều hành, quản lý và các dịch vụ hỗ trợ</b></td>
							   <td class="align-c"><b>Cung cấp dịch vụ cho các bên không liên quan</b></td>
							   <td class="align-c"><b>Tài chính nội bộ tập đoàn</b></td>
							   <td class="align-c"><b>Các dịch vụ tài chính theo quy định</b></td>
							   <td class="align-c"><b>Bảo hiểm</b></td>
							   <td class="align-c"><b>Nắm giữ cổ phần hoặc các công cụ vốn khác</b></td>
							   <td class="align-c"><b>Công ty không hoạt động</b></td>
							   <td class="align-c"><b>Khác</b></td>
							 </tr>
							 
							<xsl:for-each select="$PL04_ND132/Muc_II/CTiet">
									<xsl:variable name="currentRows" select="position()"/>
						<tr>
							  <td class="align-l"><xsl:value-of select="ct1_ten"/></td>
							 <td class="align-r"><xsl:value-of select="ct2"/></td>
							 <td class="align-r"><xsl:value-of select="ct3_ten"/></td>
							 <td class="align-r">[<xsl:if test="ct4 = 'true' or ct4 = '1'">x</xsl:if>]</td>
							 <td class="align-r">[<xsl:if test="ct5 = 'true' or ct5 = '1'">x</xsl:if>]</td>
							 <td class="align-r">[<xsl:if test="ct6 = 'true' or ct6 = '1'">x</xsl:if>]</td>
							 <td class="align-r">[<xsl:if test="ct7 = 'true' or ct7 = '1'">x</xsl:if>]</td>
							 <td class="align-r">[<xsl:if test="ct8 = 'true' or ct8 = '1'">x</xsl:if>]</td>
							 <td class="align-r">[<xsl:if test="ct9 = 'true' or ct9 = '1'">x</xsl:if>]</td>
							 <td class="align-r">[<xsl:if test="ct10 = 'true' or ct10 = '1'">x</xsl:if>]</td>
							 <td class="align-r">[<xsl:if test="ct11 = 'true' or ct11 = '1'">x</xsl:if>]</td>
							 <td class="align-r">[<xsl:if test="ct12 = 'true' or ct12 = '1'">x</xsl:if>]</td>
							 <td class="align-r">[<xsl:if test="ct13 = 'true' or ct13 = '1'">x</xsl:if>]</td>
							 <td class="align-r">[<xsl:if test="ct14 = 'true' or ct14 = '1'">x</xsl:if>]</td>
							 <td class="align-r">[<xsl:if test="ct15 = 'true' or ct15 = '1'">x</xsl:if>]</td>
							 <td class="align-r"><xsl:value-of select="ct16"/></td>
						</tr>
					</xsl:for-each>
				</table>	
	</div>	
   </div>
	 <br/><br/>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>	  
<xsl:call-template name="tkhaiFooter-03TNDN-TT80">   
</xsl:call-template>
<div><b><i>Ghi chú: </i></b>Những cột chỉ tiêu nào không có thông tin thì bỏ trống.</div>
<!--<div>1 Người nộp thuế đánh dấu “x” vào cột hình thức quan hệ liên kết kê khai theo quy định tại khoản 2 Điều 5 Nghị định này. Trường hợp bên liên kết thuộc nhiều hơn một hình thức quan hệ liên kết, người nộp thuế đánh dấu “x” vào các ô tương ứng.</div>
<div>2 Người nộp thuế đánh dấu “x” vào dòng trường hợp miễn trừ áp dụng tương ứng.</div>
<div>3 Giá trị phân bổ cho cơ sở thường trú cần kê khai và chú thích rõ là phân bổ doanh thu hay chi phí cho cơ sở thường trú.</div>
<div>4 Người nộp thuế kê khai “x” đối với giao dịch thuộc phạm vi áp dụng APA và “không” đối với giao dịch không thuộc phạm vi áp dụng APA. </div>-->
<div id="sigDiv"/>
</td>
</tr>
</table>
<br/><br/><br/>
</xsl:if>
	</xsl:template>		
</xsl:stylesheet>