<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="tkhaiHeader_PL_01_8_GTGT_TT89">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				<tr>
					<td style="width:80%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>-------------------------
					</td>
					<td style="width:27% ; vertical-align: top;" rowSpan="5" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
								<xsl:value-of select="$mauTKhai"/>
							</b>
								<br/>
								<span class="mtatentkhai" style="font-size:9pt">(<xsl:value-of select="$moTaBieuMau"/>) </span>
							</div>
						</div>
					</td>
				</tr>

				<tr>
					<td class="bketitle align-c">
						<b>
							PHỤ LỤC THÔNG TIN ĐỀ NGHỊ HOÀN THUẾ GIÁ TRỊ GIA TĂNG
						</b>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<i>
							(Kèm theo Tờ khai mẫu số mẫu số <xsl:value-of select="$ttkthue/TKhaiThue/moTaBMau"/>)
						</i>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<b>[01b]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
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
						<b>[05] </b>Mã số thuế: 
							<xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
							</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_giamthue_NQ43">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>

	<br/><span>Tôi cam đoan những nội dung kê khai trên là đúng và chịu trách nhiệm trước pháp luật về những nội dung đã khai./.
</span>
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
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
			<tr>
				
				<td width="20%">
					Họ và tên: <br/> <br/>
					Chứng chỉ nghiệp vụ chuyên môn về thuế số:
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
		<!-- <tr>
	                <td><i><b><u>Ghi chú:</u></b>Doanh nghiệp xổ số, bảo hiểm, bán hàng đa cấp kê khai toàn bộ cá nhân có phát sinh doanh thu trong năm tính thuế, không phân biệt có phát sinh khấu trừ thuế hay không phát sinh khấu trừ thuế</i></td>
					
				</tr> -->
	</xsl:template>    
  
  <xsl:param name="nhomPl018VuotGioiHan" select="''"/>
	<xsl:template match="/">
	    <xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Kèm theo Thông tư số 89/2026/TT-BTC ngày 30 tháng 6 năm 2026 Bộ trưởng Bộ Tài chính'"/>
		<xsl:variable name="ghiChuPL" select="'Kèm theo Tờ khai mẫu số 02/GTGT'"/>
	  <!-- Phụ lục 01-8/GTGT TT80 -->
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_8_GTGT"/>	
		<xsl:variable name="pl01_8" select="HSoThueDTu/HSoKhaiThue/PLuc/Pluc_01_8_GTGT"/>
		<xsl:call-template name="tkhaiHeader_PL_01_8_GTGT_TT89">
			<xsl:with-param name="mauTKhai" select="'01-8/GTGT'"/>
			<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			<xsl:with-param name="tenPL" select="'PHỤ LỤC THÔNG TIN ĐỀ NGHỊ HOÀN THUẾ GIÁ TRỊ GIA TĂNG'"/>
			<xsl:with-param name="ghiChuPL" select="' (Kèm theo Tờ khai mẫu số 02/GTGT)'"/>
		</xsl:call-template>
<div><b>1. Thông tin về khoản thu đề nghị hoàn trả: </b></div>
							<!--<div  class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>-->			
                      <table class="tkhai_table">
                        <tr>
							<td class="align-c" rowspan="2"><b>STT</b></td>
							<td class="align-c" colspan="2"><b>Kỳ đề nghị hoàn thuế</b></td>
							<td class="align-c" rowspan="2"><b>Trường hợp đề nghị hoàn thuế</b></td>
							<td class="align-c" rowspan="2"><b>Số tiền đề nghị hoàn trong kỳ (VNĐ)</b></td>
							<td class="align-c" rowspan="2"><b>Ghi chú</b></td>
						</tr>
						<tr>
							<td class="align-c"><b>Từ kỳ</b></td>
							<td class="align-c"><b> Đến kỳ</b></td>
						</tr>
						<tr>
							<td class="align-c">(1)</td>
							<td class="align-c">(2)</td>
							<td class="align-c">(3)</td>
							<td class="align-c">(4)</td>
							<td class="align-c">(5)</td>
							<td class="align-c">(6)</td>
						</tr>
				<xsl:for-each select="$pl01_8/TTinDNHT/CTietTTinDNHT">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								
								<td class="align-l"><xsl:if test="ct2_TuKy_LoaiKy = 'Q' ">Q</xsl:if><xsl:value-of select="ct2_TuKy_KyKeKhai"/></td>
								<td class="align-l"><xsl:if test="ct3_DenKy_LoaiKy = 'Q' ">Q</xsl:if><xsl:value-of select="ct3_DenKy_KyKeKhai"/></td>
							    <td class="align-l"><xsl:value-of select="ct4_ten"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
	         					<td class="align-l"><xsl:value-of select="ct6"/></td>
	         				</tr>	
	         		</xsl:for-each>	
							
			</table><br/>
		<div>   Dự án thuộc danh sách bị dừng hoặc cấm thực hiện dự án đầu tư (nếu có)[<xsl:if test="$pl01_8/daDungCamTH = 'true' or $pl01_8/daDungCamTH = '1'">x</xsl:if>] </div>
		<div><b>  - Mục tiêu dự án </b></div>
		<div><b>    + Ngành nghề đầu tư </b></div>
		<!-- <tr>
					     <td> Ngành nghề đầu tư: <xsl:value-of select="$tkchinh/PLuc/Pluc_01_8_GTGT/"/> </td>
				    </tr> -->
		<div>      [<xsl:if test="$pl01_8/daKinhDoanhCoDk = 'true' or $pl01_8/daKinhDoanhCoDk = '1'">x</xsl:if>] Dự án thuộc ngành nghề kinh doanh có điều kiện </div>
		<div>      [<xsl:if test="$pl01_8/daCoGPKinhDoanhCoDk = 'true' or $pl01_8/daCoGPKinhDoanhCoDk = '1'">x</xsl:if>] Đã có giấy phép ngành nghề kinh doanh có điều kiện </div>
		<tr>
		<td>     + Hình thức đầu tư: <xsl:value-of select="$pl01_8/hinhThucDt"/> </td>
		</tr>
		<br/>
		<tr>
		<td>     + Dự án có sử dụng đất: <xsl:value-of select="$pl01_8/duAnSuDungDat"/> </td>
		</tr>
		<br/>
		<tr>
		<td>     + Dự án có hoạt động xây dựng (nếu có): <xsl:value-of select="$pl01_8/duAnXayDung"/> </td>
		</tr>
		<br/>
		<div><b>  - Thông tin về vốn điều lệ:</b></div>
		            <tr>
					     <td>     + Vốn điều lệ đăng ký: <xsl:value-of select="ihtkk:formatNumber($pl01_8/vonDieuLeDk)"/> </td>
				    </tr>
					<br/>
					<tr>
					     <td>     + Vốn điều lệ đăng ký theo tiến độ (nếu có): <xsl:value-of select="ihtkk:formatNumber($pl01_8/vonDieuLeDkTienDo)"/> </td>
				    </tr>
					<br/>
					<tr>
					     <td>       +  Vốn điều lệ đã góp đến thời điểm nộp hồ sơ đề nghị hoàn: <xsl:value-of select="ihtkk:formatNumber($pl01_8/vonDieuLeDaGop)"/> </td>
				    </tr>
					<br/>
		<div><b>  - Thông tin về thời gian đầu tư:</b></div>
<div>    [<xsl:if test="$pl01_8/khongChiaGd = 'true' or $pl01_8/khongChiaGd = '1'">x</xsl:if>] Không chia giai đoạn/hạng mục</div>
		<!-- <div>[<xsl:if test="$pl01_8/khongChiaGd> = 'true' or $pl01_8/khongChiaGd> = '1'" >x</xsl:if>] Không chia giai đoạn/hạng mục</div> -->
		            <tr>
					     <td>           + Thời gian triển khai:  <xsl:value-of select="$pl01_8/thoiGianTKTu"/> -<xsl:value-of select="$pl01_8/thoiGianTKDen"/></td>
				    </tr>
					<br/>
					<tr>
					     <td>           + Thời gian hoàn thành:  <xsl:value-of select="$pl01_8/thoiGianHT"/> </td>
				    </tr>
					<br/>
					<tr>
					     <td>           + Thời điểm phát sinh doanh thu:  <xsl:value-of select="ihtkk:stringDatetime($pl01_8/thoiDiemPsdt,'dd/mm/yyyy')"/> </td>
				    </tr>
		<br/>
		<div>    [<xsl:if test="$pl01_8/coChiaGd = 'true' or $pl01_8/coChiaGd = '1'">x</xsl:if>] Có chia giai đoạn/hạng mục: <td>      Số lượng giai đoạn/hạng mục (nếu có):   <xsl:value-of select="$pl01_8/soGiaiDoan"/> </td></div>
		 

		   <table class="tkhai_table">
                        <tr>
							<td class="align-c"><b>Giai đoạn/Hạng mục</b></td>
							<td class="align-c"><b>Thời gian triển khai</b></td>
							<td class="align-c"><b>Thời gian hoàn thành</b></td>
							<td class="align-c"><b>Thời điểm phát sinh doanh thu</b></td>
							<td class="align-c"><b>Đề nghị hoàn </b></td>
						</tr>
				<xsl:for-each select="$pl01_8/DsGiaiDoan/CTietDsGiaiDoan">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="giaiDoan"/></td>
							    <td class="align-l"><xsl:value-of select="thoiGianTKTu"/>-<xsl:value-of select="thoiGianTKDen"/></td>
								<td class="align-l"><xsl:value-of select="thoiGianHT"/></td>
								<td class="align-l"><xsl:value-of select="ihtkk:stringDatetime(thoiDiemPsdt,'dd/mm/yyyy')"/></td>
								<td class="align-l"><xsl:if test="deNghiHoan = 'true' or deNghiHoan = '1'">x</xsl:if></td>
								
	         				</tr>	
	         		</xsl:for-each>	
							
			</table><br/>
			<div><b>2. Thông tin về hóa đơn, chứng từ hàng hóa, dịch vụ mua vào đề nghị hoàn: </b></div>
			<div><b>2.1 Thông tin hóa đơn mua vào </b></div>
			<table class="tkhai_table">
			<tr>
							<td class="align-c" rowspan="2"><b>STT</b></td>
							<td class="align-c" rowspan="2"><b>Loại Hoá đơn</b></td>
							<td class="align-c" colspan="4"><b>Hoá đơn</b></td>
							<td class="align-c" rowspan="2"><b>Tên người bán</b></td>
							<td class="align-c" rowspan="2"><b>Mã số thuế người bán</b></td>
							<td class="align-c" rowspan="2"><b>Giá trị HHDV mua vào chưa có thuế GTGT</b></td>
							<td class="align-c" rowspan="2"><b>Thuế suất(%)</b></td>
							<td class="align-c" rowspan="2"><b>Tiền thuế GTGT</b></td>
							<td class="align-c" rowspan="2"><b>Ghi chú</b></td>
							<td class="align-c" rowspan="2"><b>Trạng thái hóa đơn</b></td>
							<td class="align-c" rowspan="2"><b>Lý do bổ sung hóa đơn</b></td>
							<td class="align-c" rowspan="2"><b>Hồ sơ giải trình đính kèm (nếu có)</b></td>
						</tr>
						<tr>
							<td class="align-c"><b>Mẫu số</b></td>
							<td class="align-c"><b>Ký hiệu</b></td>
							<td class="align-c"><b>Số</b></td>
							<td class="align-c"><b>Ngày, tháng, năm ký hóa đơn</b></td>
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
							<td class="align-c">(11)</td>
							<td class="align-c">(12)</td>
							<td class="align-c">(13)</td>
							<td class="align-c">(14)</td>
							<td class="align-c">(15)</td>
						</tr>
			<tr>
				<td class="align-c"><b>1</b></td>
				<td colspan="14"><b>Hóa đơn có ngày lập thuộc kỳ đề nghị hoàn</b></td>
			</tr>
			<xsl:choose>
				<xsl:when test="contains($nhomPl018VuotGioiHan, '|HDDT_TRONG_KY|')">
					<tr><td colspan="15"><b>NNT xem trên chức năng ứng dụng để được hỗ trợ với dữ liệu lớn.</b></td></tr>
				</xsl:when>
				<xsl:otherwise>
					<xsl:for-each select="$pl01_8/HoaDonChungTu/HDCoNgayLap/CTietHDCoNgayLap">
							<xsl:variable name="currentRows" select="position()"/>
								<tr>
									  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
									  <td><xsl:value-of select="tenLoaiHoaDon"/></td>
									  <td class="align-c"><xsl:value-of select="maMauSo"/></td>
									  <td class="align-c"><xsl:value-of select="kyHieu"/></td>
									  <td class="align-c"><xsl:value-of select="so"/></td>
									   <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ngayThangNam,'dd/mm/yyyy')"/></td>
									   <td class="align-c"><xsl:value-of select="tenNguoiBan"/></td>
									   <td class="align-c"><xsl:value-of select="mstNguoiBan"/></td>
									  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(giaTriHHDV)"/></td>
									  <td class="align-c"><xsl:value-of select="thueSuat"/></td>
									  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(tienThueGTGT)"/></td>
									  <td class="align-c"><xsl:value-of select="ghiChu"/></td>
									  <td class="align-c"><xsl:value-of select="tenTrangThaiHD"/></td>
									  <td class="align-c"><xsl:value-of select="tenLyDoBs"/></td>
									 <td class="align-c"><xsl:value-of select="hoSoGiaiTrinh"/></td>
								</tr>
						</xsl:for-each>
                </xsl:otherwise>
            </xsl:choose>
									
					<tr>
						<td class="align-c"><b>2</b></td>
						<td colspan="14"><b>Hóa đơn có ngày lập không thuộc kỳ đề nghị hoàn</b></td>
					</tr>
					<xsl:choose>
                    <xsl:when test="contains($nhomPl018VuotGioiHan, '|HDDT_NGOAI_KY|')">
                        <tr><td colspan="15"><b>NNT xem trên chức năng ứng dụng để được hỗ trợ với dữ liệu lớn.</b></td></tr>
                    </xsl:when>
                    <xsl:otherwise>
                         <xsl:for-each select="$pl01_8/HoaDonChungTu/HDCoNlKhongThuocKy/CTietHDCoNlKhongThuocKy">
						<xsl:variable name="currentRows" select="position()"/>
									<tr>
									  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
									  <td><xsl:value-of select="tenLoaiHoaDon"/></td>
									  <td class="align-c"><xsl:value-of select="maMauSo"/></td>
									  <td class="align-c"><xsl:value-of select="kyHieu"/></td>
									  <td class="align-c"><xsl:value-of select="so"/></td>
									   <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ngayThangNam,'dd/mm/yyyy')"/></td>
									   <td class="align-c"><xsl:value-of select="tenNguoiBan"/></td>
									   <td class="align-c"><xsl:value-of select="mstNguoiBan"/></td>
									  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(giaTriHHDV)"/></td>
									  <td class="align-c"><xsl:value-of select="thueSuat"/></td>
									  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(tienThueGTGT)"/></td>
									  <td class="align-c"><xsl:value-of select="ghiChu"/></td>
									  <td class="align-c"><xsl:value-of select="tenTrangThaiHD"/></td>
									  <td class="align-c"><xsl:value-of select="tenLyDoBs"/></td>
									 <td class="align-c"><xsl:value-of select="hoSoGiaiTrinh"/></td>
								</tr>
					</xsl:for-each>
				</xsl:otherwise>
			</xsl:choose>
							<tr>
							    
								<td colspan="2" class="align-c"><b>Tổng cộng</b></td>
								<td/>
								<td/>
								<td/>
								<td/>
								<td/>
								<td/>
								<td/>
								<td/>
								<td class="align-r"><b>[09.2]   <xsl:value-of select="ihtkk:formatNumber($pl01_8/HoaDonChungTu/tongCt11)"/></b></td>
								<td/>
								<td/>
								<td/>
								<td/>
							</tr>
			</table>
			<div><b>2.2 Thông tin Chứng từ, giấy nộp tiền vào NSNN, biên lai nộp thuế</b></div>
			<table class="tkhai_table">
			            <tr>
							<td class="align-c" rowspan="2"><b>STT</b></td>
							<td class="align-c" colspan="4"><b>Chứng từ nộp thuế</b></td>
							<td class="align-c" rowspan="2"><b>MST bên Việt Nam nộp thay nhà thầu (Nếu có)</b></td>
							<td class="align-c" rowspan="2"><b>Chương</b></td>
							<td class="align-c" rowspan="2"><b>Tiểu mục</b></td>
							<td class="align-c" rowspan="2"><b>Tiền thuế GTGT</b></td>
						</tr>
						<tr>
							<td class="align-c"><b>Mẫu số</b></td>
							<td class="align-c"><b>Ký hiệu</b></td>
							<td class="align-c"><b>Số</b></td>
							<td class="align-c"><b>Ngày, tháng, năm</b></td>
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
						</tr>
			<tr>
				<td class="align-c"><b>1</b></td>
				<td colspan="8"><b>Thông tin nộp thuế của CQT</b></td>
			</tr>
			<xsl:for-each select="$pl01_8/HoaDonChungTu/ChungTuNopCQT/CTietChungTuNopCQT">
					<xsl:variable name="currentRows" select="position()"/>
						<tr>
							  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							 
							  <td class="align-c"><xsl:value-of select="maMauSo"/></td>
							  <td class="align-c"><xsl:value-of select="kyHieu"/></td>
							  <td class="align-c"><xsl:value-of select="so"/></td>
							   <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ngayThangNam,'dd/mm/yyyy')"/></td>
							   <td class="align-c"><xsl:value-of select="mstNopThay"/></td>
							   <td class="align-c"><xsl:value-of select="(tenChuong[normalize-space(.) != ''] | maChuong[not(../tenChuong[normalize-space(.) != ''])])[1]"/></td>
							   <td class="align-c"><xsl:value-of select="(tenTieuMuc[normalize-space(.) != ''] | maTieuMuc[not(../tenTieuMuc[normalize-space(.) != ''])])[1]"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(tienThueGTGT)"/></td>
						</tr>
				</xsl:for-each>
							
			<tr>
				<td class="align-c"><b>2</b></td>
				<td colspan="14"><b>Thông tin nộp thuế của cơ quan Hải quan</b></td>
			</tr>
			<xsl:for-each select="$pl01_8/HoaDonChungTu/ChungTuNopHaiQuan/CTietChungTuNopHaiQuan">
				<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							
							  <td class="align-c"><xsl:value-of select="maMauSo"/></td>
							  <td class="align-c"><xsl:value-of select="kyHieu"/></td>
							  <td class="align-c"><xsl:value-of select="so"/></td>
							   <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ngayThangNam,'dd/mm/yyyy')"/></td>
							   <td class="align-c"><xsl:value-of select="mstNopThay"/></td>
							   <td class="align-c"><xsl:value-of select="(tenChuong[normalize-space(.) != ''] | maChuong[not(../tenChuong[normalize-space(.) != ''])])[1]"/></td>
							   <td class="align-c"><xsl:value-of select="(tenTieuMuc[normalize-space(.) != ''] | maTieuMuc[not(../tenTieuMuc[normalize-space(.) != ''])])[1]"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(tienThueGTGT)"/></td>
						</tr>
			</xsl:for-each>
					<tr>  
								<td colspan="2" class="align-c"><b>Tổng cộng</b></td>
								<td/>
								<td/>
								<td/>
								<td/>
								<td/>
								<td/>
								<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01_8/HoaDonChungTu/tongCt9)"/></b></td>
								
							</tr>
	
			</table>
			<div><b>Thông tin giá trị gia tăng mua vào của dự án đầu tư được bù trừ trong kỳ hoàn</b></div>
			<table class="tkhai_table">
                        <tr>
							<td class="align-c"><b>Kỳ thuế</b></td>
							<td class="align-c"><b>Mã giao dịch điện tử</b></td>
							<td class="align-c"><b>Lần bổ sung</b></td>
							<td class="align-c"><b>Thuế giá trị gia tăng mua vào của dự án đầu tư bù trừ với thuế giá trị gia tăng phải nộp của hoạt động sản xuất kinh doanh cùng kỳ tính thuế</b></td>
							<td class="align-c"><b>Thuế giá trị gia tăng mua vào của dự án đầu tư bù trừ với thuế giá trị gia tăng phải nộp của hoạt động sản xuất kinh doanh cùng kỳ tính thuế của chủ đầu tư (trường hợp người nộp thuế được chủ đầu tư giao quản lý dự án đầu tư)</b></td>
						   <td class="align-c"><b>Lý do điều chỉnh</b></td>
						</tr>
						<tr>
							<td class="align-c">(1)</td>
							<td class="align-c">(2)</td>
							<td class="align-c">(3)</td>
							<td class="align-c">(4)</td>
							<td class="align-c">(5)</td>
							<td class="align-c">(6)</td>
						</tr>
				<xsl:for-each select="$pl01_8/HoaDonChungTu/GtgtMvDadt/CTietGtgtMvDadt">
<!-- 							<xsl:variable name="currentRows" select="position()"/> -->
							<tr>
								<!-- <td class="align-c"><xsl:value-of select="$currentRows"/></td> -->
							    <td class="align-l"><xsl:value-of select="kyThue"/></td>
								<td class="align-l"><xsl:value-of select="maGiaoDich"/></td>
								<td class="align-l"><xsl:value-of select="lanBS"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(thueGtgt)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(thueGtgtChuDT)"/></td>
								<td class="align-l"><xsl:value-of select="ghiChu"/></td>
	         				</tr>	
	         		</xsl:for-each>	
							<tr>  
								<td colspan="3" class="align-c"><b>Tổng cộng</b></td>
								<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01_8/HoaDonChungTu/tongThueGtgt)"/></b></td>
								<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01_8/HoaDonChungTu/tongThueGtgtChuDT)"/></b></td>
								<td/>
							</tr>
			</table><br/>
			
			<div><b>Thông tin kê điều chỉnh tăng, giảm thuế giá trị gia tăng còn được khấu trừ của các kỳ trước (nếu có):</b></div>
			<div><b>Danh sách các tờ khai có điều chỉnh tăng/giảm trong kỳ hoàn:</b></div>
			
			<table class="tkhai_table">
                        <tr>
							<td class="align-c"><b>Kỳ thuế</b></td>
							<td class="align-c"><b>Mã giao dịch điện tử</b></td>
							<td class="align-c"><b>Lần bổ sung</b></td>
							<td class="align-c"><b>Số thuế Điều chỉnh tăng [25]</b></td>
							<td class="align-c"><b>Số thuế Điều chỉnh giảm [27]</b></td>
						   <td class="align-c"><b>Lý do điều chỉnh</b></td>
						</tr>
						<tr>
							<td class="align-c">(1)</td>
							<td class="align-c">(2)</td>
							<td class="align-c">(3)</td>
							<td class="align-c">(4)</td>
							<td class="align-c">(5)</td>
							<td class="align-c">(6)</td>
						</tr>
				<xsl:for-each select="$pl01_8/HoaDonChungTu/DsTKTangGiam/CTietDsTKTangGiam">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="ct1"/></td>
							    <td class="align-l"><xsl:value-of select="ct2"/></td>
								<td class="align-l"><xsl:value-of select="ct3"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct4)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
								<td class="align-l"><xsl:value-of select="ct6"/></td>
	         				</tr>	
	         		</xsl:for-each>	
							<tr>  
								<td colspan="3" class="align-c"><b>Tổng cộng</b></td>
								<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01_8/HoaDonChungTu/tong_ct4_TKTangGiam)"/></b></td>
								<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01_8/HoaDonChungTu/tong_ct5_TKTangGiam)"/></b></td>
								<td/>
							</tr>
			</table><br/>
			<div><b>Danh sách các tờ khai có kê khai bổ sung trong kỳ hoàn:</b></div>
			
			<table class="tkhai_table">
                        <tr>
							<td class="align-c"><b>Kỳ thuế</b></td>
							<td class="align-c"><b>Mã giao dịch điện tử</b></td>
							<td class="align-c"><b>Lần bổ sung</b></td>
							<td class="align-c"><b>Ngày CQT tiếp nhận tờ khai</b></td>
							<td class="align-c"><b>Thuế giá trị gia tăng đầu vào của dự án đầu tư chưa được hoàn chuyển kỳ sau  </b></td>
						   <td class="align-c"><b>Ghi chú</b></td>
						</tr>
						<tr>
							<td class="align-c">(1)</td>
							<td class="align-c">(2)</td>
							<td class="align-c">(3)</td>
							<td class="align-c">(4)</td>
							<td class="align-c">(5)</td>
							<td class="align-c">(6)</td>
						</tr>
				<xsl:for-each select="$pl01_8/HoaDonChungTu/DsTKCoBS/CTietDsTKCoBS">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="ct1"/></td>
							    <td class="align-l"><xsl:value-of select="ct2"/></td>
								<td class="align-l"><xsl:value-of select="ct3"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:stringDatetime(ct4,'dd/mm/yyyy')"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
								<td class="align-l"><xsl:value-of select="ct6"/></td>
	         				</tr>	
	         		</xsl:for-each>	
							<tr>  
								<td colspan="4" class="align-c"><b>Tổng cộng</b></td>
								<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01_8/HoaDonChungTu/tong_ct5_TKCoBS)"/></b></td>
								
								<td/>
							</tr>
			</table><br/>
			<div> <b>3. Hình thức đề nghị hoàn trả:</b> </div>	
						<div><b><i>a) Bù trừ cho khoản phải nộp NSNN: </i></b></div>
							<!--<div  class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>-->
			 <table class="tkhai_table">
                        <tr>
							<td class="align-c"><b>STT</b></td>
							<td class="align-c"><b>Mã số thuế</b></td>
							<td class="align-c"><b>Mã định danh khoản phải nộp (nếu có)</b></td>
							<td class="align-c"><b>Cơ quan quản lý thu</b></td>
							<td class="align-c"><b>Địa bàn hành chính</b></td>
							<td class="align-c"><b>Tiểu mục</b></td>
							<td class="align-c"><b>Kỳ thuế</b></td>
							<td class="align-c"><b>Số tiền đề nghị bù trừ (VNĐ)</b></td>
							<td class="align-c"><b>Số tiền bù trừ với số thuế phát sinh của kỳ tính thuế tiếp theo</b></td>
							<td class="align-c"><b>Ghi chú</b></td>
							</tr>
							<tr>
								<td class="align-c">(1)</td>
								<td class="align-c">(2)</td>
								<td class="align-c">(3)</td>
								<td class="align-c">(4)</td>
								<td class="align-c">(4a)</td>
								<td class="align-c">(5)</td>
								<td class="align-c">(6)</td>
								<td class="align-c">(7)</td>
                                <td class="align-c">(8)</td>
								<td class="align-c">(9)</td>
                             </tr>
                                
                              <xsl:for-each select="$pl01_8/HThucDNHT/BuTruChoKhoanPNop/CTietBuTru">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="ct2_mst"/></td>
								<td class="align-l"><xsl:value-of select="ct3"/></td>
								<td class="align-l"><xsl:value-of select="ct4_ten"/></td>
								<td class="align-l"><xsl:value-of select="ct4a"/>-<xsl:value-of select="ct4a_tenXa"/>-<xsl:value-of select="ct4a_tenTinh"/></td>
								<td class="align-l"><xsl:value-of select="(ct5_ten[normalize-space(.) != ''] | ct5_ma[not(../ct5_ten[normalize-space(.) != ''])])[1]"/></td>
								<td class="align-l"><xsl:value-of select="ct6_KyKeKhai"/></td>
	         					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct7)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct8)"/></td>
	         					<td class="align-l"><xsl:value-of select="ct9"/></td>
	         					</tr>					
	         				</xsl:for-each>	
							<tr>
							<td class="align-c" colspan="7"><b>Tổng cộng</b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01_8/HThucDNHT/BuTruChoKhoanPNop/tongCot7)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01_8/HThucDNHT/BuTruChoKhoanPNop/tongCot8)"/></b></td>
							<td/>
							</tr>
					</table>
			<div><b>b) Hoàn trả trực tiếp:</b>&gt; <xsl:value-of select="ihtkk:formatNumber($pl01_8/HThucDNHT/HoanTraTrucTiep/HinhThucHoanTra/soTienHoan)"/>&gt; đồng             </div>  
				<div>     Hình thức hoàn trả: </div> 
				<div>     Chuyển khoản: Tên chủ tài khoản: <xsl:value-of select="$pl01_8/HThucDNHT/HoanTraTrucTiep/HinhThucHoanTra/tenChuTaiKhoan"/></div>
				<div>     Tài khoản số: <xsl:value-of select="$pl01_8/HThucDNHT/HoanTraTrucTiep/HinhThucHoanTra/taiKhoanSo"/></div>
				<div>     Tại Ngân hàng (KBNN): <xsl:value-of select="$pl01_8/HThucDNHT/HoanTraTrucTiep/HinhThucHoanTra/taiNganHang_ten"/> </div>         
			     
		<table style="page-break-inside: avoid;width:100%">
			<tr>
				<td>		  
					<div class="ghichu">   
						<xsl:call-template name="tkhaiFooter_giamthue_NQ43"/>
					</div>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
	</xsl:template>		
</xsl:stylesheet>