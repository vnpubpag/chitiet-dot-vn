<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
	<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="BieuNguDatNuoc">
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
				<div style="width:80% ">
					<xsl:value-of select="$ghuchuTK_"/>
				</div>
			</td>
			<td/>
		</tr>
	</xsl:template><xsl:template name="tkhaiHeader_01_TTDB_TT80_283">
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
					<td class="align-c">
						<b>[01] Kỳ tính thuế: </b>
						<xsl:if test="$kieuKy='M'"> 
							<xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/><br/>
						</xsl:if>
						<xsl:if test="$kieuKy='D'">Lần phát sinh 
							<xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/><br/>
						</xsl:if>	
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
			<table class="ttinnnt_table" width="100%">
				<tr>
					<td colspan="3">
						<b>[04] Tên người nộp thuế: </b><xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[05] Mã số thuế: </b>
							<xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				<xsl:if test="$ttkthue/DLyThue">
					<tr>
						<td colspan="3">
							<b>[06] Tên đại lý thuế (nếu có): </b>
								<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[07] </b> Mã số thuế:
								<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<b>[08] </b> Hợp đồng đại lý thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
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
							<b>[07] Mã số thuế: </b>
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
						<b>[09]</b> Tên đơn vị phụ thuộc/địa điểm kinh doanh của hoạt động sản xuất kinh doanh khác tỉnh nơi đóng trụ sở chính: 
                            <xsl:value-of select="$tkchinh/Header/ct09"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[10]</b> Mã số thuế đơn vị phụ thuộc/Mã số địa điểm kinh doanh:
                            <xsl:value-of select="$tkchinh/Header/ct10"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[11]</b> Địa chỉ nơi có hoạt động sản xuất kinh doanh khác tỉnh nơi đóng trụ sở chính:
					</td>
				</tr>
				<tr>
					<td>
						<b>     [11a]</b> Xã/phường/đặc khu:  
                            <xsl:value-of select="$tkchinh/Header/DiaChiHDSXKDKhacTinhNDTSC/ct11a_phuongXa_ten"/>
					</td>
					<td>
						<b>[11b]</b> Quận/Huyện:  
                            <xsl:value-of select="$tkchinh/Header/DiaChiHDSXKDKhacTinhNDTSC/ct11b_quanHuyen_ten"/>
					</td>
					<td>
						<b>[11c] </b>Tỉnh/Thành phố:
                            <xsl:value-of select="$tkchinh/Header/DiaChiHDSXKDKhacTinhNDTSC/ct11c_tinhTP_ten"/>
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
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo nghị định 373/2025/NĐ-CP'"/>
		<xsl:call-template name="tkhaiHeader_01_TTDB_TT80_283">
			<xsl:with-param name="mauTKhai" select="'01/TTĐB'"/>
			<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			<!-- <xsl:with-param name="ghuchuTK"   select="'(trừ hoạt động sản xuất, pha chế xăng sinh học)'"/> -->
		</xsl:call-template>
		<br/>
		<div><b>A.	Đối với hoạt động sản xuất, kinh doanh hàng hóa, dịch vụ chịu thuế TTĐB (trừ hoạt động sản xuất, pha chế xăng sinh học)</b></div>
		<div class="ndungtkhai_div">
            <div class="content">
				<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
				<table class="tkhai_table">
					<tr>
						<td class="align-c"><b>STT</b></td>
						<td class="align-c"><b>Tên hàng hoá, dịch vụ</b></td>
						<td class="align-c"><b>Đơn vị tính</b></td>
						<td class="align-c"><b>Số lượng tiêu thụ trong kỳ</b></td>
						<td class="align-c"><b>Doanh thu bán (chưa có thuế GTGT)</b></td>
						<td class="align-c"><b>Giá tính thuế TTĐB</b></td>
						<td class="align-c"><b>Thuế suất (%)</b></td>
						<td class="align-c"><b>Thuế TTĐB được khấu trừ</b></td>
						<td class="align-c"><b>Thuế TTĐB phải nộp</b></td>
						<td class="align-c"><b>Bù trừ với thuế TTĐB chưa được khấu trừ của xăng khoáng nguyên liệu dùng để sản xuất, pha chế xăng sinh học (nếu có)</b></td>
						<td class="align-c"><b>Thuế TTĐB còn phải nộp</b></td>
					</tr>
					<tr>
						<td class="align-c">(1)</td>
						<td class="align-c">(2)</td>
						<td class="align-c">(3)</td>
						<td class="align-c">(4)</td>
						<td class="align-c">(5)</td>
						<td class="align-c">(6)</td>
						<td class="align-c">(7)</td>
						<td class="align-c">(8)</td>
						<td class="align-c">(9) = (6) x (7) - (8)</td>
						<td class="align-c">(10)</td>
						<td class="align-c">(11) = (9) - (10)</td>
					</tr>
					<tr>
						<td class="align-c"><b>I</b></td>
						<td class="align-l"><b>Hàng hoá chịu thuế TTĐB</b></td>
  						<td/>
						<td/>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB_A/HangHoaChiuThueTTDB/tongDongIcot5)"/></b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB_A/HangHoaChiuThueTTDB/tongDongIcot6)"/></b></td>
						<td/>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB_A/HangHoaChiuThueTTDB/tongDongIcot8)"/></b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB_A/HangHoaChiuThueTTDB/tongDongIcot9)"/></b></td>	
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB_A/HangHoaChiuThueTTDB/tongDongIcot10)"/></b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB_A/HangHoaChiuThueTTDB/tongDongIcot11)"/></b></td>	
          			</tr>
					<tr>
						<td class="align-c"><b>1</b></td>
						<td><b>Hàng hóa sản xuất trong nước</b></td>
						<td/>
						<td/>
						<td/>
						<td/>
						<td/>
						<td/>
						<td/>
						<td/>
						<td/>
					</tr>
					<xsl:for-each select="$tkchinh/BangChiTietThueTTDB_A/HangHoaChiuThueTTDB/HHoaSXTrongNuoc/NDungHHoaSXTrongNuoc">
						<xsl:variable name="currentRows" select="position()"/>
						<tr>
							<td/>
							<td class="align-l"><xsl:value-of select="ct2_tenHH"/></td>
							<td class="align-c"><xsl:value-of select="ct3"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct4)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct6)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct7)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct8)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct9)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct10)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct11)"/></td>
						</tr>
					</xsl:for-each>
					<tr>
						<td class="align-c"><b>2</b></td>
						<td><b>Hàng hóa nhập khẩu bán ra trong nước</b></td>
						<td/>
						<td/>
						<td/>
						<td/>
						<td/>
						<td/>
						<td/>
						<td/>
						<td/>
					</tr>
					<xsl:for-each select="$tkchinh/BangChiTietThueTTDB_A/HangHoaChiuThueTTDB/HHoaNKBanRaTrongNuoc/NDungHHoaNKBanRaTrongNuoc">
						<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td/>
								<td class="align-l"><xsl:value-of select="ct2_tenHH"/></td>
								<td class="align-c"><xsl:value-of select="ct3"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct4)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct6)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct7)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct8)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct9)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct10)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct11)"/></td>
							</tr>
					</xsl:for-each>	
					<tr>
						<td class="align-c"><b>II</b></td>
						<td><b>Dịch vụ chịu thuế TTĐB</b></td>
						<td/>
						<td/>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB_A/DVuChiuThueTTDB/tongDongIIcot5)"/></b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB_A/DVuChiuThueTTDB/tongDongIIcot6)"/></b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB_A/DVuChiuThueTTDB/tongDongIIcot7)"/></b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB_A/DVuChiuThueTTDB/tongDongIIcot8)"/></b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB_A/DVuChiuThueTTDB/tongDongIIcot9)"/></b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB_A/DVuChiuThueTTDB/tongDongIIcot10)"/></b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB_A/DVuChiuThueTTDB/tongDongIIcot11)"/></b></td>
					</tr>
					<xsl:for-each select="$tkchinh/BangChiTietThueTTDB_A/DVuChiuThueTTDB/NDungDichVuChiuTheTTDB">
						<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="ct2_tenHH"/></td>
								<td class="align-c"><xsl:value-of select="ct3"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct4)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct6)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct7)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct8)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct9)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct10)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct11)"/></td>
							</tr>
					</xsl:for-each>
					<tr>
						<td class="align-c"><b>III</b></td>
						<td><b>Hàng hoá thuộc trường hợp không phải chịu thuế TTĐB</b></td>
						<td/>
						<td/>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB_A/HHoaKhongChiuThueTTDB/tongDongIIIcot5)"/></b></td>
						<td/>
						<td/>
						<td/>
						<td/>
						<td/>
						<td/>
					</tr>
					<tr>
						<td class="align-c">1</td>
						<td>Hàng hoá xuất khẩu</td>
						<td/>
						<td/>
						<td/>
						<td/>
						<td/>
						<td/>
						<td/>
						<td/>
						<td/>
					</tr>
					<xsl:for-each select="$tkchinh/BangChiTietThueTTDB_A/HHoaKhongChiuThueTTDB/HangHoaXuatKhau/NDungHangHoaXuatKhau">
						<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td/>
								<td class="align-l"><xsl:value-of select="ct2_tenHH"/></td>
								<td class="align-c"><xsl:value-of select="ct3"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct4)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct6)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct7)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct8)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct9)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct10)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct11)"/></td>
							</tr>
					</xsl:for-each>
					<tr>
						<td class="align-c">2</td>
						<td>Hàng hoá bán để xuất khẩu</td>
						<td/>
						<td/>
						<td/>
						<td/>
						<td/>
						<td/>
						<td/>
						<td/>
						<td/>
					</tr>
					<xsl:for-each select="$tkchinh/BangChiTietThueTTDB_A/HHoaKhongChiuThueTTDB/HangHoaBanDeXuatKhau/NDungHHBanDeXuatKhau">
						<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td/>
								<td class="align-l"><xsl:value-of select="ct2_tenHH"/></td>
								<td class="align-c"><xsl:value-of select="ct3"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct4)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct6)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct7)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct8)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct9)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct10)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct11)"/></td>
							</tr>
					</xsl:for-each>
					<tr>
						<td class="align-c">3</td>
						<td>Hàng hoá gia công để xuất khẩu</td>
						<td/>
						<td/>
						<td/>
						<td/>
						<td/>
						<td/>
						<td/>
						<td/>
						<td/>
					</tr>
					<xsl:for-each select="$tkchinh/BangChiTietThueTTDB_A/HHoaKhongChiuThueTTDB/HangHoaGiaCongDeXuatKhau/NDungHHGiaCongDeXuatKhau">
						<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td/>
								<td class="align-l"><xsl:value-of select="ct2_tenHH"/></td>
								<td class="align-c"><xsl:value-of select="ct3"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct4)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct6)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct7)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct8)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct9)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct10)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct11)"/></td>
							</tr>
					</xsl:for-each>
					<tr>
						<td/>
						<td class="align-l" colspan="3"><b>Tổng cộng: (I+II+III)</b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB_A/tongDoanhThuBanChuaThue)"/></b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB_A/tongGiaTinhThue)"/></b></td>
						<td/>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB_A/tongThueKhauTru)"/></b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB_A/tongThuePhaiNop)"/></b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB_A/tongBuTru)"/></b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB_A/tongThueConPhaiNop)"/></b></td>
					</tr>
				</table>
			</div>
		<br/>
		<div><b>B.	Đối với cơ sở sản xuất, pha chế xăng sinh học</b></div>
		<br/>
		<table class="tkhai_table">
					<tr>
						<td class="align-c" rowspan="2"><b>STT</b></td>
						<td class="align-c" rowspan="2"><b>Tên hàng hoá, dịch vụ</b></td>
						<td class="align-c" rowspan="2"><b>ĐVT</b></td>
						<td class="align-c" rowspan="2"><b>Số lượng tiêu thụ trong kỳ</b></td>
						<td class="align-c" colspan="3"><b>Lượng nguyên liệu mua vào của kỳ khai thuế trước liền kề</b></td>
						<td class="align-c" rowspan="2"><b>Thuế TTĐB đã nộp của nguyên liệu mua vào</b></td>
						<td class="align-c" rowspan="2"><b>Tỷ lệ xăng khoáng trong xăng sinh học (%)</b></td>
						<td class="align-c" rowspan="2"><b>Thuế TTĐB còn được khấu trừ kỳ trước chuyển sang</b></td>
						<td class="align-c" rowspan="2"><b>Thuế TTĐB đầu vào được khấu trừ tương ứng hàng hóa bán ra</b></td>
						<td class="align-c" rowspan="2"><b>Doanh thu bán (chưa có thuế GTGT)</b></td>
						<td class="align-c" rowspan="2"><b>Giá tính thuế TTĐB</b></td>
						<td class="align-c" rowspan="2"><b>Thuế suất (%)</b></td>
						<td class="align-c" rowspan="2"><b>Thuế TTĐB phải nộp</b></td>
						<td class="align-c" rowspan="2"><b>Thuế TTĐB chưa được khấu trừ trong kỳ</b></td>
						<td class="align-c" rowspan="2"><b>Bù trừ với số thuế TTĐB phải nộp của hàng hóa, dịch vụ khác </b></td>
						<td class="align-c" rowspan="2"><b>Thuế TTĐB của xăng khoáng đề nghị hoàn</b></td>
						<td class="align-c" rowspan="2"><b>Thuế TTĐB của xăng khoáng còn được khấu trừ chuyển kỳ sau</b></td>
					</tr>
					<tr>
						<td class="align-c"><b>Tên</b></td>
						<td class="align-c"><b>Lượng</b></td>
						<td class="align-c"><b>ĐVT</b></td>
					</tr>
					<tr>
						<td class="align-c">(1)</td>
						<td class="align-c">(2)</td>
						<td class="align-c">(3)</td>
						<td class="align-c">(4)</td>
						<td class="align-c">(5)</td>
						<td class="align-c">(6)</td>
						<td class="align-c">(7)</td>
						<td class="align-c">(8)</td>
						<td class="align-c">(9)</td>
						<td class="align-c">(10)</td>
						<td class="align-c">(11) =(8)/(6)x(9)x(4)</td>
						<td class="align-c">(12)</td>
						<td class="align-c">(13)</td>
						<td class="align-c">(14)</td>
						<td class="align-c">(15)=(13)x(14)-(11)-(10) &gt;0</td>
						<td class="align-c">(16)=(13)x(14)-(11)-(10) ≤0</td>
						<td class="align-c">(17)</td>
						<td class="align-c">(18)</td>
						<td class="align-c">(19)=(16)-(17)-(18)</td>
					</tr>
					<xsl:for-each select="$tkchinh/BangChiTietThueTTDB_B/NoiDungXangSinhHoc">
						<xsl:variable name="currentRows" select="position()"/>
						<tr>
							<td class="align-c"><xsl:value-of select="$currentRows"/></td>
							<td class="align-l"><xsl:value-of select="ct2_tenHH"/></td>
							<td class="align-c"><xsl:value-of select="ct3"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct4)"/></td>
							<td class="align-l"><xsl:value-of select="LuongNVLMuaVaoKyTruoc/ct5_tenNVL"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(LuongNVLMuaVaoKyTruoc/ct6)"/></td>
							<td class="align-c"><xsl:value-of select="LuongNVLMuaVaoKyTruoc/ct7"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct8)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct9)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct10)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct11)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct12)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct13)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct14)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct15)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct16)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct17)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct18)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct19)"/></td>
						</tr>
					</xsl:for-each>
					<tr>
						<td/>
						<td class="align-l" colspan="2"><b>Tổng cộng: </b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB_B/ct20)"/></b></td>
						<td/>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB_B/ct21)"/></b></td>
						<td/>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB_B/ct22)"/></b></td>
						<td/>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB_B/ct23)"/></b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB_B/ct24)"/></b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB_B/ct25)"/></b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB_B/ct26)"/></b></td>
						<td/>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB_B/ct27)"/></b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB_B/ct28)"/></b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB_B/ct29)"/></b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB_B/ct30)"/></b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB_B/ct31)"/></b></td>
					</tr>
		</table>
				
	</div>
	<br/>
		<div><i>(TTĐB: tiêu thụ đặc biệt; GTGT: giá trị gia tăng)</i></div>
		
		<xsl:call-template name="tkhaiFooter_TT80"/>
		<div><b>        <u><i>Ghi chú:</i></u></b></div>
		<div><i>        1. Chỉ tiêu [09], [10], [11]: Khai thông tin của đơn vị phụ thuộc, địa điểm kinh doanh có hoạt động sản xuất, gia công hàng hoá chịu thuế TTĐB hoặc cung ứng dịch vụ chịu thuế TTĐB (trừ hoạt động kinh doanh xổ số điện toán) tại địa phương khác tỉnh nơi đóng trụ sở chính theo quy định tại điểm d khoản 1 Điều 11 Nghị định số 126/2020/NĐ-CP ngày 19/10/2020 của Chính phủ. Trường hợp có nhiều đơn vị phụ thuộc, địa điểm kinh doanh đóng trên nhiều huyện do Cục Thuế quản lý thì chọn 1 đơn vị đại diện để kê khai vào chỉ tiêu này. Trường hợp có nhiều đơn vị phụ thuộc, địa điểm kinh doanh đóng trên nhiều huyện do Chi cục Thuế khu vực quản lý thì chọn 1 đơn vị đại diện cho huyện do Chi cục Thuế khu vực quản lý để kê khai vào chỉ tiêu này.</i></div>
		<div><i>        2. Tổng cộng cột (10) tại mục A phải bằng tổng cộng cột (17) tại mục B</i></div>
		<div><i>        3. Tổng cộng cột (8) = Tổng cộng cột (13) Bảng I và cột (12) Bảng II trên bảng kê 01-2/TTĐB.</i></div>
		<div><i>        4. Nội dung nêu trong dấu ( ) chỉ là giải thích hoặc ví dụ.</i></div>			
		<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
	</xsl:template>		
</xsl:stylesheet>