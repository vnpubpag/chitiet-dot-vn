<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếễọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỄỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt/KTThue"/><xsl:param name="kieuKyhddt" select="$ttchunghddt/LKTThue"/><xsl:template name="tkhaiHeader-KHBS01">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>

		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PL01_KHBS"/>	
		<xsl:variable name="KHBS01" select="HSoThueDTu/HSoKhaiThue/PLuc/PL01_KHBS"/>
		<div class="header_div">
			<table class="ttinnnt_table" style="width:100%">
				<tr>
					<td style="width:77%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>-------------------------
						<br/><b>TỜ KHAI BỔ SUNG</b>
					</td>
					<td style="width:23% ; vertical-align: top;" rowSpan="5" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
									<xsl:value-of select="$mauTKhai"/>
								</b>
								<br/>
								<span class="mtatentkhai" style="font-size:9pt">(
                            <xsl:value-of select="$moTaBieuMau"/>
                            ) </span>
							</div>
						</div>
					</td>
				</tr>
				<tr>
					<td class="mtatentkhai">
						<div style="width:80% ">
							<xsl:value-of select="$ghuchuTK"/>
						</div>
					</td>
				</tr>
			</table>
			<br/>
			<table class="ttinnnt_table">
				<tr>
					<td colspan="3"><b>[01]</b> Mẫu tờ khai: <xsl:value-of select="$KHBS01/Header/tenTKhai"/></td>
				</tr>
				<tr>
					<td colspan="3"><b>[02]</b> Mã giao dịch điện tử: <xsl:value-of select="$KHBS01/Header/maGiaoDich"/></td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[03]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>
				<tr>
					<td colspan="3"><b>[04] </b>Bổ sung lần thứ:  <xsl:value-of select="$KHBS01/Header/soLan"/></td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[05]</b> Tên người nộp thuế: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[06]</b> Mã số thuế: 
						<xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				<xsl:if test="not($ttkthue/DLyThue)">
					<tr>
						<td><b>[07]</b> Tên đại lý thuế (nếu có): </td>
					</tr>
					<tr>
						<td><b>[08]</b> Mã số thuế: </td>
					</tr>
					<tr>
						<td><b>[09]</b>  Hợp đồng đại lý thuế: Số </td>
						<td> Ngày: 
                        </td>
					</tr>
				</xsl:if>
				<xsl:if test="$ttkthue/DLyThue">
					<tr>
						<td colspan="3">
							<b>[07]</b> Tên đại lý thuế (nếu có): 
										<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
									</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[08]</b> Mã số thuế: 
							<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
						</td>
					</tr>
					<tr>
						<td>
							<b>[09]</b>  Hợp đồng đại lý thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
						</td>
						<td> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
						</td>
					</tr>
				</xsl:if>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<br/><span>  Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./... </span>
	<div class="footer_div">
		<table>
		<tr>
				<td width="25%">
					<br/>
					<b/>
				</td>
				<td width="15%"/>
				<td width="55%" class="align-c">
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
				<td width="15%">
				
					 <br/> <br/>
					
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="55%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="55%" style="text-align:center"/>
				</xsl:if>
			</tr>
		
			<tr>
				
				<td width="25%"/>
				<td width="15%"/>
				<td width="55%" class="align-c">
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
	    <xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="''"/>
		 <xsl:variable name="ghiChuPL" select="''"/>

		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PL01_KHBS"/>	
		<xsl:variable name="KHBS01" select="HSoThueDTu/HSoKhaiThue/PLuc/PL01_KHBS"/>
			<xsl:call-template name="tkhaiHeader-KHBS01">
		<xsl:with-param name="mauTKhai" select="'01/KHBS'"/>
		<xsl:with-param name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 80/2021/TT-BTC ngày 29 tháng 9 năm 2021 của Bộ trưởng Bộ Tài chính'"/>
		<xsl:with-param name="tenPL" select="'TỜ KHAI BỔ SUNG'"/>
		<xsl:with-param name="ghiChuPL" select="' (Kèm theo Tờ khai thuế sử dụng đất phi nông nghiệp mẫu số 02/TK-SDDPNN)'"/>
	  </xsl:call-template>

		<div class="ndungtkhai_div">
            <div class="content">
				<div class="align-l"><b>A. Xác định tăng/giảm số thuế phải nộp và tiền chậm nộp, tăng/giảm số thuế được khấu trừ, tăng/giảm số thuế đề nghị hoàn:</b></div>
				<div class="align-l"><b>I. Xác định tăng/giảm số thuế phải nộp và tiền chậm nộp:</b></div>
				<div class="align-l">1. Số thuế phải nộp trên tờ khai điều chỉnh tăng/giảm:</div>
				<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
					<table class="tkhai_table">
                        <tr>
							<td class="align-c"><b>STT</b></td>
							<td class="align-c"><b>Tên Tiểu mục</b></td>
							<td class="align-c"><b>Tăng/giảm số thuế phải nộp (tăng ghi (+), giảm ghi (-))</b></td>
						</tr>
						<tr>
							<td class="align-c">(1)</td>
							<td class="align-c">(2)</td>
							<td class="align-c">(3)</td>
						</tr>
						<xsl:for-each select="$KHBS01/Muc_A/Muc_I/Muc_1/ChiTiet">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="ct2_ma"/> - <xsl:value-of select="ct2_ten"/> </td>
	         					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct3)"/></td>
	         				</tr>
					</xsl:for-each>
					        <tr>
								<td/>
								<td class="align-c"><b>Tổng cộng: [10]</b></td>
								<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($KHBS01/Muc_A/Muc_I/Muc_1/tongCong_ct10)"/></b></td>
	         		        </tr>
					</table>
				</div>
				<div class="align-l">2. Số thuế phải nộp trên Phụ lục phân bổ điều chỉnh tăng/giảm:</div>
				<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
					<table class="tkhai_table">
                        <tr>
							<td class="align-c" rowspan="2"><b>STT</b></td>
							<td class="align-c" rowspan="2"><b>Tên (đơn vị phụ thuộc, địa điểm kinh doanh/tên mặt hàng/tỉnh nơi không có đơn vị phụ thuộc/địa điểm kinh doanh/đơn vị tiêu thụ/cơ sở khai thác)</b></td>
							<td class="align-c" rowspan="2"><b>Mã số thuế/mã số địa điểm kinh doanh (nếu có)</b></td>
							<td class="align-c" colspan="2"><b>Địa bàn hoạt động sản xuất, kinh doanh</b></td>
							<td class="align-c" rowspan="2"><b>Cơ quan thuế quản lý địa bàn nhận phân bổ</b></td>
							<td class="align-c" rowspan="2"><b>Số tiền thuế phải nộp điều chỉnh tăng/ giảm (tăng ghi (+), giảm ghi (-))</b></td>
						</tr>
						<tr>
							<td class="align-c"><b>Huyện</b></td>
							<td class="align-c"><b>Tỉnh</b></td>
						</tr>
						<tr>
							<td class="align-c">(1)</td>
							<td class="align-c">(2)</td>
							<td class="align-c">(3)</td>
							<td class="align-c">(4)</td>
							<td class="align-c">(5)</td>
							<td class="align-c">(6)</td>
							<td class="align-c">(7)</td>
						</tr>
						<xsl:for-each select="$KHBS01/Muc_A/Muc_I/Muc_2/DSachPLuc/BKePLuc">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="ten_PLuc"/></td>
								<td class="align-l"/>
								<td class="align-l"/>
								<td class="align-l"/>
								<td class="align-l"/>
								<td class="align-l"/>
	         				</tr>
							<xsl:if test="ma_PLuc ='009601'  or ma_PLuc ='006601'            or ma_PLuc ='006602'            or ma_PLuc ='002602'            or ma_PLuc ='002603'            or ma_PLuc ='002605'            or ma_PLuc ='004301'            or ma_PLuc ='009701'            or ma_PLuc ='010101'            ">			
								<xsl:for-each select="CTietPLuc/ChiTiet">
									<tr>
										<td class="align-l"/>
										<td class="align-l">
			
												<xsl:value-of select="substring-before(ct2_ten,'-')"/>- <xsl:value-of select="ct2_ma"/> -<xsl:value-of select="substring-after(ct2_ten,'-')"/>

										</td>
										<xsl:if test="$KHBS01/Header/maTKhai!='914'">
											<td class="align-l">
												<xsl:value-of select="ct3_ma"/>
											</td>
										</xsl:if>
										<xsl:if test="$KHBS01/Header/maTKhai='914'">
											<td class="align-l">
												<xsl:value-of select="ct3_ma"/> - <xsl:value-of select="ct3_ten"/>
											</td>
										</xsl:if>
										<td class="align-l"><xsl:value-of select="ct04_ten"/></td>
										<td class="align-l"><xsl:value-of select="ct05_ten"/></td>
										<td class="align-l"><xsl:value-of select="ct06_ten"/></td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct7)"/></td>
									</tr>
								</xsl:for-each>
								</xsl:if>
								<xsl:if test="ma_PLuc !='009601'  and ma_PLuc !='006601'            and ma_PLuc !='006602'            and ma_PLuc !='002602'            and ma_PLuc !='002603'            and ma_PLuc !='002605'            and ma_PLuc !='004301'            and ma_PLuc !='009701'            and ma_PLuc !='010101'            ">
								<xsl:for-each select="CTietPLuc/ChiTiet">
									<tr>
										<td class="align-l"/>
										<td class="align-l">
											
												<xsl:value-of select="ct2_ma"/> - <xsl:value-of select="ct2_ten"/>

										</td>
										<xsl:if test="$KHBS01/Header/maTKhai!='914'">
											<td class="align-l">
												<xsl:value-of select="ct3_ma"/>
											</td>
										</xsl:if>
										<xsl:if test="$KHBS01/Header/maTKhai='914'">
											<td class="align-l">
												<xsl:value-of select="ct3_ma"/> - <xsl:value-of select="ct3_ten"/>
											</td>
										</xsl:if>
										<td class="align-l"><xsl:value-of select="ct04_ten"/></td>
										<td class="align-l"><xsl:value-of select="ct05_ten"/></td>
										<td class="align-l"><xsl:value-of select="ct06_ten"/></td>
										<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct7)"/></td>
									</tr>
								</xsl:for-each>
								</xsl:if>
					</xsl:for-each>
					        <tr>
								<td class="align-c" colspan="6"><b>Tổng cộng: [11]</b></td>
								<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($KHBS01/Muc_A/Muc_I/Muc_2/DSachPLuc/tongCong_ct11)"/></b></td>
	         		        </tr>
					</table>
					<br/>
					<div class="align-l">3. Xác định số tiền chậm nộp điều chỉnh tăng/giảm (tăng ghi (+), giảm ghi (-)):</div>
                    
							<div class="align-l">a) Số ngày chậm nộp tính đến ngày 
							<xsl:value-of select="ihtkk:stringDatetime($KHBS01/Muc_A/Muc_I/Muc_3/ct3a_1,'dd/mm/yyyy')"/>: <xsl:value-of select="$KHBS01/Muc_A/Muc_I/Muc_3/ct3a_2"/></div>
					
					<div class="align-l">b) Số tiền chậm nộp tăng/giảm: <xsl:value-of select="ihtkk:formatNumber($KHBS01/Muc_A/Muc_I/Muc_3/ct3b)"/></div>
				
				<div class="align-l"><b>II. Số thuế được khấu trừ điều chỉnh tăng/giảm:</b></div>
				<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
					<table class="tkhai_table">
                        <tr>
							<td class="align-c"><b>STT</b></td>
							<td class="align-c"><b>Tên Tiểu mục</b></td>
							<td class="align-c"><b>Tăng/giảm số thuế khấu trừ (tăng ghi (+), giảm ghi (-))</b></td>
						</tr>
						<tr>
							<td class="align-c">(1)</td>
							<td class="align-c">(2)</td>
							<td class="align-c">(3)</td>
						</tr>
						<xsl:for-each select="$KHBS01/Muc_A/Muc_II/ChiTiet">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="ct2_ma"/> - <xsl:value-of select="ct2_ten"/></td>
	         					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct3)"/></td>
	         				</tr>
					</xsl:for-each>
					        <tr>
								<td/>
								<td class="align-c"><b>Tổng cộng: [12]</b></td>
								<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($KHBS01/Muc_A/Muc_II/tongCong_ct12)"/></b></td>
	         		        </tr>
					</table>
					<div class="align-l"><b>III. Số thuế đề nghị hoàn điều chỉnh tăng/giảm:</b></div>
				<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam </i></div>
					<table class="tkhai_table">
                        <tr>
							<td class="align-c"><b>STT</b></td>
							<td class="align-c"><b>Tên Tiểu mục</b></td>
							<td class="align-c"><b>Tăng/giảm số thuế đề nghị hoàn (tăng ghi (+), giảm ghi (-))</b></td>
						</tr>
						<tr>
							<td class="align-c">(1)</td>
							<td class="align-c">(2)</td>
							<td class="align-c">(3)</td>
						</tr>
						<xsl:for-each select="$KHBS01/Muc_A/Muc_III/ChiTiet">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="ct2_ma"/> -  <xsl:value-of select="ct2_ten"/></td>
	         					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct3)"/></td>
	         				</tr>
					</xsl:for-each>
					        <tr>
								<td/>
								<td class="align-c"><b>Tổng cộng: [13]</b></td>
								<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($KHBS01/Muc_A/Muc_III/tongCong_ct13)"/></b></td>
	         		        </tr>
					</table>
					<div class="align-l"><b>B. Số thuế thu hồi hoàn và tiền chậm nộp (nếu có):</b></div>
					<div class="align-l"><b>I. Số thuế thu hồi hoàn:</b></div>
                        <div class="align-l">1. Số tiền thu hồi hoàn: <xsl:value-of select="ihtkk:formatNumber($KHBS01/Muc_B/Muc_I/ct_1)"/>: Đồng Việt Nam.</div>
						
						<div class="align-l">2. Quyết định hoàn thuế: Số <xsl:value-of select="$KHBS01/Muc_B/Muc_I/ct_2_so"/> ngày <xsl:value-of select="ihtkk:stringDatetime($KHBS01/Muc_B/Muc_I/ct_2_ngay,'dd/mm/yyyy')"/> cơ quan thuế ban hành quyết định <xsl:value-of select="$KHBS01/Muc_B/Muc_I/ct_2_CQT_ten"/></div>
						<div class="align-l">3. Lệnh hoàn thuế: Số <xsl:value-of select="$KHBS01/Muc_B/Muc_I/ct_3_so"/> ngày <xsl:value-of select="ihtkk:stringDatetime($KHBS01/Muc_B/Muc_I/ct_3_ngay,'dd/mm/yyyy')"/></div>
					<div class="align-l"><b>II. Tiền chậm nộp:</b></div>
                        <div class="align-l">1. Số ngày nhận được tiền hoàn thuế: <xsl:value-of select="$KHBS01/Muc_B/Muc_II/ct_1"/></div>
						<div class="align-l">2. Số tiền chậm nộp (= số tiền đã được hoàn phải nộp trả NSNN x số ngày nhận được tiền hoàn thuế x mức chậm nộp): <xsl:value-of select="ihtkk:formatNumber($KHBS01/Muc_B/Muc_II/ct_2)"/></div>
		</div>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>		  
   <div class="ghichu">   
		<xsl:call-template name="tkhaiFooter"/>
	</div>
<div id="sigDiv"/>
</td>
</tr>
</table>
	</xsl:template>		
</xsl:stylesheet>