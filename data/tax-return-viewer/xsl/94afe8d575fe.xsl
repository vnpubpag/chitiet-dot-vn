<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
	<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt/KTThue"/><xsl:param name="kieuKyhddt" select="$ttchunghddt/LKTThue"/><xsl:template name="BieuNguDatNuoc">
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
			<td class="tentkhai">
				<xsl:value-of select="translate($ttkthue_/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
			</td>
		</tr>
		<tr>
			<td class="mtatentkhai">
				<!--<div style="width:80% ">-->
					<xsl:value-of select="$ghuchuTK_"/>
				<!--</div>-->
			</td>
			<td/>
		</tr>
	</xsl:template><xsl:template name="tkhaiHeader_02_TAIN">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				<xsl:call-template name="BieuNguDatNuoc">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="ttkthue_" select="$ttkthue"/>
					<xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
				</xsl:call-template>
				<tr>
					<td class="align-c"><b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[02]</b> Lần đầu: [X] <b>[03] </b>Bổ sung lần thứ: [ ]    
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[02]</b> Lần đầu: [ ] <b>[03] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				</tr>
			</table>
			<br/>
			<table class="ttinnnt_table" width="100%">
				<tr>
					<td colspan="3">
						<b>[04] Tên người nộp thuế: </b><xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[05] Mã số thuế: </b><xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				<xsl:if test="$ttkthue/DLyThue">
					<tr>
						<td colspan="3">
							<b>[06] Tên đại lý thuế (nếu có): </b><xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[07] </b>Mã số thuế: <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="2"><b>[08] </b> Hợp đồng đại lý thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
						</td>
						<td> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="not($ttkthue/DLyThue)">
					<tr>
						<td colspan="3">
							<b>[06] Tên đại lý thuế (nếu có): </b>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[07] </b>Mã số thuế:
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<b>[08] </b> Hợp đồng đại lý thuế: Số  
                        </td>
						<td> Ngày: 
                        </td>
					</tr>
				</xsl:if>
				<tr>
					<td colspan="3">
						<b>[09]</b> Địa chỉ nơi khai thác tài nguyên khác tỉnh với nơi đóng trụ sở chính: 
					</td>
				</tr>
				<tr>
					<td>
						<b>     [09a]</b> Phường/xã:  
                            <xsl:value-of select="$tkchinh/Header/CT09/ct09a_phuongXa_ten"/>
					</td>
					<td>
						<b>[09b]</b> Quận/Huyện:  
                            <xsl:value-of select="$tkchinh/Header/CT09/ct09b_quanHuyen_ten"/>
					</td>
					<td>
						<b>[09c] </b>Tỉnh/Thành phố:
                            <xsl:value-of select="$tkchinh/Header/CT09/ct09c_tinhTP_ten"/>
					</td>
				</tr>
			</table>		
		</div>
	</xsl:template>
	<xsl:template name="tkhaiFooter_TT80">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>

	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./.</span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
			<tr>
				
				<td width="20%">
					Họ và tên: <br/> <br/>
					Chứng chỉ hành nghề số:
				</td>
				<td colspan="1" width="20%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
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
					<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
	</xsl:template>    
	
	<xsl:template match="/">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 80/2021/TT-BTC ngày 29 tháng 9 năm 2021 của Bộ trưởng Bộ Tài chính'"/>
		<xsl:variable name="ghiChuPL" select="''"/>
		<xsl:call-template name="tkhaiHeader_02_TAIN">
			<xsl:with-param name="mauTKhai" select="'02/TAIN'"/>
			<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			<xsl:with-param name="ghuchuTK" select="''"/>
		</xsl:call-template>
		
		<div class="ndungtkhai_div">
			<div class="content">
				<div class="donvitien"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
					<table class="tkhai_table">
						<tr>
							<td class="align-c" rowspan="2"><b>STT</b></td>
							<td class="align-c" rowspan="2"><b>Tên loại tài nguyên</b></td>
							<td class="align-c" colspan="2"><b>Sản lượng tài nguyên tính thuế</b></td>
							<td class="align-c" rowspan="2"><b>Giá tính thuế đơn vị tài nguyên</b></td>
							<td class="align-c" rowspan="2"><b>Thuế suất (%)</b></td>
							<td class="align-c" rowspan="2"><b>Mức thuế tài nguyên ấn định trên 1 đơn vị tài nguyên</b></td>
							<td class="align-c" rowspan="2"><b>Thuế tài nguyên phải nộp theo quyết toán năm</b></td>                            
							<td class="align-c" rowspan="2"><b>Thuế tài nguyên đã kê khai trong năm </b></td>		   						   						   
							<td class="align-c" rowspan="2"><b>Chênh lệch giữa số quyết toán với đã kê khai</b></td>						   						   						   						   						   
						</tr>
						<tr>
							<td class="align-c"><b>Đơn vị tính</b></td>
							<td class="align-c"><b>Sản lượng</b></td>					    
						</tr>
						<tr>
							<td class="align-c">(1)</td>
							<td class="align-c">(2)</td>
							<td class="align-c">(3)</td>
							<td class="align-c">(4)</td>
							<td class="align-c">(5)</td>
							<td class="align-c">(6)</td>
							<td class="align-c">(7)</td>
							<td class="align-c">(8) = (4) x (5) x (6) hoặc (8) = (4) x (7)</td>	
							<td class="align-c">(9)</td>
							<td class="align-c">(10) = (8) - (9)</td>					   						   
						</tr>	
						<tr>
							<td class="align-c"><b>A</b></td>
							<td class="align-l"><b>Tài nguyên khai thác:</b></td>
							<td/>
							<td/>
							<td/>
							<td/>
							<td/>
							<td/>
							<td/>
							<td/>
          				</tr>						 
						<tr>
						    <td class="align-c"><b>I</b></td>
						    <td class="align-l"><b>Khoáng sản</b></td>
						    <td/>
						    <td/>
						    <td/>
						    <td/>
						    <td/>
						    <td/>
						    <td/>
						    <td/>
          				</tr>
						<xsl:for-each select="$tkchinh/BangChiTietTNguyen/TaiNguyenKhaiThac/KhoangSan/MoKhoangSan">
							<xsl:variable name="currentRows" select="position()"/>
								<tr>
									<td class="align-l"><xsl:value-of select="$currentRows"/>.</td>
									<td class="align-l"><xsl:value-of select="ten_moKhoangSan"/></td>
									<td/>
									<td/>
									<td/>
									<td/>
									<td/>
									<td/>
									<td/>
									<td/>
								</tr>
	          				<xsl:for-each select="NoiDungMoKhoangSan">
								<xsl:variable name="currentRows1" select="position()"/>
								<tr>
									<td class="align-c"><xsl:value-of select="$currentRows1"/></td>
									<td class="align-l"><xsl:value-of select="ct2_tenKhoangSan"/></td>
									<td class="align-l"><xsl:value-of select="ct3"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct4)"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct6)"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct7)"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct8)"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct9)"/></td>
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct10)"/></td>								
								</tr>
							</xsl:for-each>	       				 
						</xsl:for-each>						 											
					    <tr>
						    <td class="align-c"><b>II</b></td>
						    <td class="align-l"><b>Tài nguyên khác</b></td>
  						    <td/>
						    <td/>
						    <td/>
						    <td/>
						    <td/>
						    <td/>
						    <td/>
						    <td/>
          				</tr>
						<xsl:for-each select="$tkchinh/BangChiTietTNguyen/TaiNguyenKhaiThac/TaiNguyenKhac/NoiDungTaiNguyenKhac">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="ct2_tenKhoangSan"/></td>
								<td class="align-l"><xsl:value-of select="ct3"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct4)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct6)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct7)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct8)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct9)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct10)"/></td>			
							</tr>
						</xsl:for-each>			
						<tr>
						    <td class="align-c"><b>B</b></td>
						    <td class="align-l"><b>Tài nguyên thu mua nộp thay:</b></td>
   						    <td/>
						    <td/>
						    <td/>
						    <td/>
						    <td/>
						    <td/>
						    <td/>
						    <td/>
          				</tr>
						<xsl:for-each select="$tkchinh/BangChiTietTNguyen/TaiNguyenThuMuaNopThay/ThueTaiNguyenThuMuaNopThay">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="ct2_tenKhoangSan"/></td>
								<td class="align-l"><xsl:value-of select="ct3"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct4)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct6)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct7)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct8)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct9)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct10)"/></td>					
							</tr>
						</xsl:for-each>									
						<tr>
							<td/>
							<td class="align-"><b>Tổng cộng</b></td>
							<td/>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietTNguyen/tongSanLuong)"/></b></td>
							<td/>
							<td/>
							<td/>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietTNguyen/tongThuePhaiNop)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietTNguyen/tongThueDaKhai)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietTNguyen/tongChenhLech)"/></b></td>
  						</tr>
					</table>
				</div>		
			</div>
		<table style="page-break-inside: avoid;width:100%">
			<tr>
				<td>		  
					<xsl:call-template name="tkhaiFooter_TT80"/>
					<div><b>        <u><i>Ghi chú:</i></u></b></div>
		<div><i>        - Đối với tài nguyên khai thác được ấn định số thuế tài nguyên phải nộp trên 1 đơn vị sản lượng tài nguyên thì thuế tài nguyên phải nộp theo quyết toán năm tại chỉ tiêu (8)= (4) x (7).</i></div>
		<div><i>        - Các chỉ tiêu tại cột (2), cột (3) Tên loại Tài nguyên và đơn vị tính phải đảm bảo theo đúng quy định về khung giá tính thuế tài nguyên do Bộ Tài chính quy định; Bảng giá tính thuế tài nguyên do Ủy ban nhân dân tỉnh, thành phố ban hành.</i></div>
		<div><i>        - Chỉ tiêu tại cột (9) “Thuế tài nguyên đã kê khai trong năm”: tổng hợp từ số liệu tại cột (8) của các tờ khai tài nguyên mẫu số 01/TAIN của các tháng trong năm tính thuế đã nộp cho cơ quan thuế.</i></div>
		<div><i>        - Chỉ tiêu [09]: kê khai thông tin địa bàn nơi NNT có hoạt động khai thác tài nguyên khác tỉnh với nơi đóng trụ sở chính theo quy định tại Điểm g Khoản 1 Điều 11 Nghị định 126/2020/NĐ-CP ngày 19/10/2020 của Chính phủ. Trường hợp người nộp thuế có hoạt động khai thác tài nguyên trên nhiều huyện thì thực hiện khai vào chỉ tiêu này như sau:</i></div>
		<div><i>        + Nếu Cục Thuế là cơ quan thuế quản lý thu, người nộp thuế khai 01 huyện đại diện nơi có phát sinh hoạt động khai thác tài nguyên.</i></div>
		<div><i>        + Nếu Chi cục Thuế khu vực là cơ quan thuế quản lý thu, người nộp thuế khai 01 huyện đại diện thuộc Chi cục Thuế khu vực nơi có phát sinh hoạt động khai thác tài nguyên.</i></div>
		<div><i>        + Trường hợp người nộp thuế có văn bản giao cho đơn vị phụ thuộc trên địa bàn có hoạt động khai thác tài nguyên khác tỉnh với nơi đóng trụ sở chính trực tiếp kê khai, nộp thuế tài nguyên thì không phải khai vào chỉ tiêu này..</i></div>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>		
 	</xsl:template>		
</xsl:stylesheet>