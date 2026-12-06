<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThueDTu/TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="TBaoThueDTu/DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠ'"/><xsl:template name="tkhaiHeader-khbs">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="mauTKhaiChinh"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="tKhai"/>
		<xsl:param name="tenPL"/>
		<xsl:param name="ghiChuPL"/>
		<div class="header_div">
			<table>
			
			
				<tr>
					<td style="width:80%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>-------------------------
                    </td>
					<td style="width:17% ; vertical-align: top;" rowSpan="3" align="top">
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
					<td class="bketitle">
						<b>
							<xsl:value-of select="$tenPL"/>
						</b>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<i>
                            (Bổ sung, điều chỉnh các thông tin đã khai tại <xsl:value-of select="$ttkthue/TKhaiThue/tenTKhai"/>, 
                            mẫu số <xsl:value-of select="$mauTKhaiChinh"/>,  
                            kỳ tính thuế <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>, ngày <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayLapTKhai,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayLapTKhai,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayLapTKhai,'yyyy')"/>)
                        </i>
							</td>
				</tr>
			</table>
			<br/>
			<br/>
			<table class="ttinnnt_table">
				<tr>
					<td colspan="3">
						<b>[01] Tên người nộp thuế</b>: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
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
						<b>[03] </b> Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[04]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/NNT/tenHuyenNNT"/>
					</td>
					<td colspan="2">
						<b>[05]</b> Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
					</td>
				</tr>
				<tr>
					<td>
						<b>[06] </b> Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>
					</td>
					<td>
						<b>[07] </b>Fax: <xsl:value-of select="$ttkthue/NNT/faxNNT"/>
					</td>
					<td>
						<b>[08]</b> E-mail: <xsl:value-of select="$ttkthue/NNT/emailNNT"/>
					</td>
				</tr>
				<xsl:if test="$ttkthue/DLyThue">
					<tr>
						<td colspan="3">
							<br/>
							<b>[09] Tên đại lý thuế (nếu có): </b>
							<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[10] Mã số thuế: </b>
							<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
						</td>
					</tr>
					<tr colspan="3">
						<td>
							<b>[11]</b> Địa chỉ: <xsl:value-of select="$ttkthue/DLyThue/dchiDLyThue"/>
						</td>
					</tr>
					<tr>
						<td>
							<b>[12]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/DLyThue/tenHuyenDLyThue"/>
						</td>
						<td colspan="2">
							<b>[13] </b>Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/DLyThue/tenTinhDLyThue"/>
						</td>
					</tr>
					<tr>
						<td>
							<b>[14]</b> Điện thoại: <xsl:value-of select="$ttkthue/DLyThue/dthoaiDLyThue"/>
						</td>
						<td>
							<b>[15]</b> Fax: <xsl:value-of select="$ttkthue/DLyThue/faxDLyThue"/>
						</td>
						<td>
							<b>[16]</b> E-mail: <xsl:value-of select="$ttkthue/DLyThue/emailDLyThue"/>
						</td>
					</tr>
					<tr>
						<td>
							<b>[17] </b> Hợp đồng đại lý thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
						</td>
						<td colspan="2"> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
						</td>
					</tr>
				</xsl:if>
				<xsl:if test="not($ttkthue/DLyThue)">
					<tr>
						<td colspan="3">
							<br/>
							<b>[09] Tên đại lý thuế (nếu có): </b>
						</td>
					</tr>
					<tr>
						<td colspan="3">
							<b>[10] Mã số thuế: </b>
						</td>
					</tr>
					<tr colspan="3">
						<td>
							<b>[11]</b> Địa chỉ: </td>
					</tr>
					<tr>
						<td>
							<b>[12]</b> Quận/Huyện: </td>
						<td colspan="2">
							<b>[13] </b>Tỉnh/Thành phố: </td>
					</tr>
					<tr>
						<td>
							<b>[14]</b> Điện thoại: </td>
						<td>
							<b>[15]</b> Fax: </td>
						<td>
							<b>[16]</b> E-mail: </td>
					</tr>
					<tr>
						<td>
							<b>[17] </b> Hợp đồng đại lý thuế: Số  </td>
						<td colspan="2"> Ngày: </td>
					</tr>
				</xsl:if>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về những số liệu đã khai./... </span>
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
				
				<td width="25%">
					Họ và tên: <br/> <br/>
					Chứng chỉ hành nghề số:
				</td>
				<td colspan="1" width="30%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> Ký, ghi rõ họ tên, chức vụ và đóng dấu (nếu có)</i>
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
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 156/2013/TT-BTC ngày 6/11/2013 của Bộ Tài chính'"/>
		 
<!--start phu luc 01/KHBS-->
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PL01_KHBS">	
		<xsl:variable name="khbs" select="HSoThueDTu/HSoKhaiThue/PLuc/PL01_KHBS"/>
		 <xsl:variable name="maTKhai" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/TKhaiThue/maTKhai"/> 
		  <xsl:variable name="mauTKhaiChinh"> 
            <xsl:choose>
                <xsl:when test="$maTKhai=06">
                    <xsl:value-of select="'01/TAIN'"/>
                </xsl:when>
				 <xsl:when test="$maTKhai=71">
                    <xsl:value-of select="'02/TNDN'"/>
                </xsl:when>
				<xsl:when test="$maTKhai=41">
                    <xsl:value-of select="'01/NTNN'"/>
                </xsl:when>
				<xsl:when test="$maTKhai=73">
                    <xsl:value-of select="'03/NTNN'"/>
                </xsl:when>
				<xsl:when test="$maTKhai=59">
                    <xsl:value-of select="'01/BVMT'"/>
                </xsl:when>
				<xsl:when test="$maTKhai=61">
                    <xsl:value-of select="'01/PHLP'"/>
                </xsl:when>
				<xsl:when test="$maTKhai=128">
                    <xsl:value-of select="'01/TBVMT'"/>
                </xsl:when>
				<xsl:when test="$maTKhai=05">
                    <xsl:value-of select="'01/TTDB'"/>
                </xsl:when>
				<xsl:when test="$maTKhai=132">
                    <xsl:value-of select="'01/TĐ-GTGT'"/>
                </xsl:when>
				<xsl:when test="$maTKhai=133">
                    <xsl:value-of select="'03/TĐ-TAIN'"/>
                </xsl:when>
				<xsl:when test="$maTKhai=135">
                    <xsl:value-of select="'01/TAIN-DK'"/>
                </xsl:when>
				<xsl:when test="$maTKhai=149">
                    <xsl:value-of select="'01A/TNDN-DK'"/>
                </xsl:when>
				<xsl:when test="$maTKhai=85">
                    <xsl:value-of select="'01B/TNDN-DK'"/>
                </xsl:when>
				<xsl:when test="$maTKhai=02">
                    <xsl:value-of select="'02/GTGT'"/>
                </xsl:when>
				<xsl:when test="$maTKhai=04">
                    <xsl:value-of select="'03/GTGT'"/>
                </xsl:when>
				<xsl:when test="$maTKhai=07">
                    <xsl:value-of select="'04/GTGT'"/>
                </xsl:when>
				<xsl:when test="$maTKhai=53">
                    <xsl:value-of select="'05/GTGT'"/>
                </xsl:when>
				<xsl:when test="$maTKhai=11">
                    <xsl:value-of select="'01A/TNDN'"/>
                </xsl:when>
				<xsl:when test="$maTKhai=12">
                    <xsl:value-of select="'01B/TNDN'"/>
                </xsl:when>
                	<xsl:when test="$maTKhai=03">
                    <xsl:value-of select="'03/TNDN'"/>
                </xsl:when>
                
                <xsl:when test="$maTKhai=08">
                    <xsl:value-of select="'02/TAIN'"/>
                </xsl:when>
                <xsl:when test="$maTKhai=60">
                    <xsl:value-of select="'02/BVMT'"/>
                </xsl:when>
                <xsl:when test="$maTKhai=62">
                    <xsl:value-of select="'02/PHLP'"/>
                </xsl:when>
                <xsl:when test="$maTKhai=74">
                    <xsl:value-of select="'02/NTNN'"/>
                </xsl:when>
                <xsl:when test="$maTKhai=72">
                    <xsl:value-of select="'04/NTNN'"/>
                </xsl:when>
                <xsl:when test="$maTKhai=84">
                    <xsl:value-of select="'03A/TĐ-TAIN'"/>
                </xsl:when>
                <xsl:when test="$maTKhai=88">
                    <xsl:value-of select="'02/TAIN-DK'"/>
                </xsl:when>
                 <xsl:when test="$maTKhai=86">
                    <xsl:value-of select="'02/TNDN-DK'"/>
                </xsl:when>
                <xsl:when test="$maTKhai=304">
                    <xsl:value-of select="'06/TNDN'"/>
                </xsl:when>
			
                <xsl:otherwise>
                    <xsl:value-of select="''"/>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:variable>

			<xsl:call-template name="tkhaiHeader-khbs">
		<xsl:with-param name="mauTKhaiChinh" select="$mauTKhaiChinh"/>	
		<xsl:with-param name="mauTKhai" select="'01/KHBS'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'BẢN GIẢI TRÌNH KHAI BỔ SUNG, ĐIỀU CHỈNH'"/>
		<xsl:with-param name="ghiChuPL" select="' '"/>
	  </xsl:call-template>
			<div class="ndungtkhai_div">	
			<div class="content">
			    <div><b>A. Nội dung bổ sung, điều chỉnh thông tin đã kê khai:</b></div><br/>
				<div class="align-r"><i>Đơn vị tiền: đồng Việt Nam</i></div>
				<table class="tkhai_table">
                        <tr>
							<td class="align-c"><b>STT</b></td>
							<td class="align-c"><b>Chỉ tiêu điều chỉnh</b></td>
							<td class="align-c"><b>Mã số chỉ tiêu</b></td>
							<td class="align-c"><b>Số đã kê khai</b></td>
							<td class="align-c"><b>Số điều chỉnh</b></td>
							<td class="align-c"><b>Chênh lệch giữa số điều chỉnh với số đã kê khai</b></td>
						</tr>
						<tr>
							<td class="align-c">(1)</td>
							<td class="align-c">(2)</td>
							<td class="align-c">(3)</td>
							<td class="align-c">(4)</td>
							<td class="align-c">(5)</td>
							<td class="align-c">(6)=(5)-(4)</td>
						</tr>
						<tr>
							<td class="align-c"><b>I</b></td>
							<td colspan="5"><b>Chỉ tiêu điều chỉnh tăng số thuế phải nộp</b></td>
						</tr>
                        <xsl:for-each select="$khbs/NDUNGKHAIBOSUNGDIEUCHINH/DieuChinhTang/KHBSDieuChinhTang">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="ct2"/></td>
								<td class="align-c"><xsl:value-of select="ct3"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct4)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct6)"/></td>
							</tr>
						</xsl:for-each>
						<tr>
							<td class="align-c"><b>II</b></td>
							<td colspan="5"><b>Chỉ tiêu điều chỉnh giảm số thuế phải nộp</b></td>
						</tr>
                        <xsl:for-each select="$khbs/NDUNGKHAIBOSUNGDIEUCHINH/DieuChinhGiam/KHBSDieuChinhGiam">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="ct2"/></td>
								<td class="align-c"><xsl:value-of select="ct3"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct4)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct6)"/></td>
							</tr>
						</xsl:for-each>
						<tr>
							<td class="align-c"><b>III</b></td>
							<td colspan="5"><b>Tổng hợp điều chỉnh số thuế phải nộp, (tăng: +; giảm: -):</b></td>
						</tr>
						<tr>
							<td/>
							<td class="align-l"><b><xsl:value-of select="$khbs/NDUNGKHAIBOSUNGDIEUCHINH/TongHopDCTangGiamPNop/ct2"/></b></td>
							<td class="align-c"><b><xsl:value-of select="$khbs/NDUNGKHAIBOSUNGDIEUCHINH/TongHopDCTangGiamPNop/ct3"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($khbs/NDUNGKHAIBOSUNGDIEUCHINH/TongHopDCTangGiamPNop/ct4)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($khbs/NDUNGKHAIBOSUNGDIEUCHINH/TongHopDCTangGiamPNop/ct5)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($khbs/NDUNGKHAIBOSUNGDIEUCHINH/TongHopDCTangGiamPNop/ct6)"/></b></td>
						</tr>
			      </table>
                <div><b>B. Tính số tiền chậm nộp:</b></div><br/>
                <div>1. Số ngày chậm nộp: <xsl:value-of select="ihtkk:formatNumber($khbs/PhatChamNop/soNgayNopCham)"/></div><br/>
                <div>2. Số tiền chậm nộp (= số thuế điều chỉnh tăng x số ngày chậm nộp x mức tiền chậm nộp %): <xsl:value-of select="ihtkk:formatNumber($khbs/PhatChamNop/soTienPhatNopCham)"/></div><br/>
                <div><b>C. Nội dung giải thích và tài liệu đính kèm:</b></div><br/>
                <div>1. Người nộp thuế tự phát hiện số tiền thuế đã được hoàn phải nộp trả NSNN là <xsl:value-of select="ihtkk:formatNumber($khbs/NOIDUNGGIAITHICH/soTienTraNSNN)"/> đồng thuộc Lệnh hoàn trả khoản thu NSNN hoặc Lệnh hoàn trả kiêm bù trừ khoản thu NSNN số <xsl:value-of select="$khbs/NOIDUNGGIAITHICH/quyetDinhHoanThueSo"/> 
                
                ngày <xsl:value-of select="ihtkk:stringDatetime($khbs/NOIDUNGGIAITHICH/ngay,'dd/mm/yyyy')"/> 
                
                
của <xsl:value-of select="$khbs/NOIDUNGGIAITHICH/tenCQT"/> </div> <br/>
                <div>- Số ngày nhận được tiền hoàn thuế: <xsl:value-of select="ihtkk:formatNumber($khbs/NOIDUNGGIAITHICH/soNgayNhanDuocTienHoan)"/></div><br/>
                <div>- Số tiền chậm nộp (= số tiền đã được hoàn phải nộp trả NSNN x số ngày nhận được tiền hoàn thuế x mức tiền chậm nộp %): <xsl:value-of select="ihtkk:formatNumber($khbs/NOIDUNGGIAITHICH/soTienChamNop)"/></div><br/>
                <div>2. Lý do khác: <xsl:value-of select="$khbs/NOIDUNGGIAITHICH/lyDoKhac"/></div><br/>                               
			</div>
			</div>
			<xsl:call-template name="tkhaiFooter"/>	
		</xsl:if>
	<div class="ghichu">	
		<div><b><i><u>Ghi chú:</u></i></b></div><br/>
		<div><i>a) Hướng dẫn kê khai mục III. Tổng hợp điều chỉnh số thuế phải nộp, (tăng: +; giảm: -) đối với khai bổ sung điều chỉnh tờ khai 01/GTGT</i></div><br/>
		<div><i>-	1. Điều chỉnh số thuế phải nộp (đối với thuế GTGT là chỉ tiêu [40])</i></div><br/>
		<div><i>-	2. Điều chỉnh số thuế GTGT chưa khấu trừ hết (chỉ tiêu [43])</i></div><br/>
		<div><i>b) Trường hợp KHBS kèm theo tờ khai thuế đối với dầu khí thì đơn vị tiền có thể là VNĐ hoặc USD./.</i></div><br/>
		</div>
	<!--end phu luc 01/KHBS-->
	<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
	</xsl:template>		
</xsl:stylesheet>